# MongoDB Atlas Setup Guide

## Quick Setup Steps

### 1. Get Your MongoDB Atlas Connection String

1. Go to [MongoDB Atlas](https://cloud.mongodb.com/)
2. Sign in to your account
3. Click on your cluster
4. Click "Connect" button
5. Choose "Connect your application"
6. Copy the connection string (it looks like this):
   ```
   mongodb+srv://<username>:<password>@<cluster>.mongodb.net/<database>?retryWrites=true&w=majority
   ```

### 2. Update Backend Environment

Replace the placeholders in your connection string:
- `<username>` - Your MongoDB Atlas username
- `<password>` - Your MongoDB Atlas password  
- `<cluster>` - Your cluster name (e.g., cluster0)
- `<database>` - Your database name (use "eldercare")

Example:
```
mongodb+srv://myuser:mypassword@cluster0.abc123.mongodb.net/eldercare?retryWrites=true&w=majority
```

### 3. Option A: Use the Automated Setup Script

Run the setup script:
```bash
setup-mongodb-atlas.bat
```

### 3. Option B: Manual Setup

1. Navigate to the backend folder:
   ```bash
   cd backend
   ```

2. Create/update the `.env` file with your MongoDB Atlas URI:
   ```env
   MONGODB_URI=mongodb+srv://your-username:your-password@your-cluster.mongodb.net/eldercare?retryWrites=true&w=majority
   ```

3. Install dependencies:
   ```bash
   npm install
   ```

4. Start the backend server:
   ```bash
   npm start
   ```

### 4. Verify Connection

The backend should show:
```
✅ MongoDB Atlas connection successful!
🚀 Server running on http://localhost:5000
```

### 5. Test the Frontend

1. Refresh your frontend application
2. Try logging in or registering
3. Data should now be saved to MongoDB Atlas instead of demo mode

## Troubleshooting

### Common Issues:

1. **Connection Timeout**
   - Check if your IP address is whitelisted in MongoDB Atlas
   - Go to Network Access in MongoDB Atlas and add your IP

2. **Authentication Failed**
   - Verify your username and password are correct
   - Make sure the database user has read/write permissions

3. **Database Not Found**
   - The database will be created automatically when first data is inserted
   - Make sure the database name in the connection string is "eldercare"

4. **CORS Errors**
   - The backend is configured to allow requests from localhost:5173 and localhost:3000
   - If using a different port, update the CORS_ORIGIN in .env

### Backend Logs

Check the backend console for detailed error messages and connection status.
