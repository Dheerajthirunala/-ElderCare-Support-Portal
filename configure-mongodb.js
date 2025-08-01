const readline = require('readline');
const fs = require('fs');
const path = require('path');

const rl = readline.createInterface({
  input: process.stdin,
  output: process.stdout
});

console.log('🔧 MongoDB Atlas Configuration Helper');
console.log('=====================================\n');

const questions = [
  'Enter your MongoDB Atlas username: ',
  'Enter your MongoDB Atlas password: ',
  'Enter your cluster name (e.g., cluster0): ',
  'Enter your database name (press Enter for "eldercare"): '
];

const answers = [];
let currentQuestion = 0;

function askQuestion() {
  if (currentQuestion < questions.length) {
    rl.question(questions[currentQuestion], (answer) => {
      // Set default for database name
      if (currentQuestion === 3 && !answer.trim()) {
        answer = 'eldercare';
      }
      answers.push(answer.trim());
      currentQuestion++;
      askQuestion();
    });
  } else {
    createConfig();
  }
}

function createConfig() {
  const [username, password, cluster, database] = answers;
  
  // Create MongoDB URI
  const mongoUri = `mongodb+srv://${encodeURIComponent(username)}:${encodeURIComponent(password)}@${cluster}.mongodb.net/${database}?retryWrites=true&w=majority`;
  
  console.log('\n📝 Creating configuration...');
  console.log('🔗 MongoDB URI:', mongoUri.replace(/\/\/[^:]+:[^@]+@/, '//***:***@'));
  
  // Create .env content
  const envContent = `# ========================================
# ElderCare Support Portal - Backend Environment
# ========================================

# ========================================
# DATABASE CONFIGURATION - MongoDB Atlas
# ========================================
MONGODB_URI=${mongoUri}
MONGO_URI=${mongoUri}
MONGO_OPTIONS_MAX_POOL_SIZE=10
MONGO_OPTIONS_SERVER_SELECTION_TIMEOUT_MS=10000
MONGO_OPTIONS_SOCKET_TIMEOUT_MS=45000
MONGO_OPTIONS_CONNECT_TIMEOUT_MS=10000

# ========================================
# SERVER CONFIGURATION
# ========================================
PORT=5000
HOST=127.0.0.1
NODE_ENV=development
API_VERSION=v1
API_PREFIX=/api

# ========================================
# SECURITY CONFIGURATION
# ========================================
JWT_SECRET=eldercare-jwt-secret-key-2024-secure-${Date.now()}
JWT_EXPIRE=30d
JWT_REFRESH_SECRET=eldercare-refresh-secret-key-2024-${Date.now()}
JWT_REFRESH_EXPIRE=7d
BCRYPT_ROUNDS=12

# ========================================
# CORS CONFIGURATION
# ========================================
CORS_ORIGIN=http://localhost:3000,http://localhost:5173,http://localhost:5174,http://127.0.0.1:5173,http://127.0.0.1:5174

# ========================================
# LOGGING CONFIGURATION
# ========================================
LOG_LEVEL=info
LOG_FILE=logs/app.log

# ========================================
# RATE LIMITING
# ========================================
RATE_LIMIT_WINDOW_MS=900000
RATE_LIMIT_MAX_REQUESTS=100

# ========================================
# FILE UPLOAD CONFIGURATION
# ========================================
MAX_FILE_SIZE=5242880
UPLOAD_PATH=uploads/
`;

  // Write to backend/.env file
  const envPath = path.join(__dirname, 'backend', '.env');
  
  try {
    fs.writeFileSync(envPath, envContent);
    console.log('✅ Configuration saved to backend/.env');
    
    // Test the connection
    console.log('\n🧪 Testing MongoDB connection...');
    testConnection(mongoUri);
    
  } catch (error) {
    console.error('❌ Error writing configuration:', error.message);
    console.log('\n📋 Manual setup required:');
    console.log('Create a file called ".env" in the backend folder with this content:');
    console.log('\n' + envContent);
    rl.close();
  }
}

async function testConnection(uri) {
  try {
    const mongoose = require('mongoose');
    
    console.log('🔗 Connecting to MongoDB Atlas...');
    
    await mongoose.connect(uri, {
      useNewUrlParser: true,
      useUnifiedTopology: true,
      serverSelectionTimeoutMS: 10000
    });
    
    console.log('✅ MongoDB Atlas connection successful!');
    console.log('🗄️ Database:', mongoose.connection.name);
    
    await mongoose.disconnect();
    console.log('🔌 Disconnected from MongoDB');
    
    console.log('\n🎉 Setup completed successfully!');
    console.log('\nNext steps:');
    console.log('1. Restart your backend server');
    console.log('2. Your data will now be saved to MongoDB Atlas');
    console.log('3. Try logging in to test the connection');
    
  } catch (error) {
    console.error('❌ MongoDB connection failed:', error.message);
    console.log('\n🔍 Common issues and solutions:');
    console.log('1. Check your username and password are correct');
    console.log('2. Ensure your IP address is whitelisted in MongoDB Atlas');
    console.log('3. Verify your cluster name is correct');
    console.log('4. Make sure your database user has read/write permissions');
    console.log('\n💡 You can whitelist all IPs (0.0.0.0/0) for development');
  }
  
  rl.close();
}

// Start the configuration process
askQuestion();
