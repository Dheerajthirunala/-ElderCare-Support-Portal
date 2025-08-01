# ElderCare Support - Frontend Demo

A modern, responsive web application for connecting elders with volunteers for support services. This is a **frontend-only demo** that works entirely in the browser with local storage.

## 🚀 Features

- **Demo Mode**: Works completely offline with local storage
- **User Authentication**: Demo login system with predefined users
- **Role-Based Access**: Elder, Volunteer, and Admin dashboards
- **Request Management**: Create, track, and manage support requests
- **Real-time Updates**: Simulated real-time functionality
- **Responsive Design**: Works on desktop, tablet, and mobile
- **Accessibility**: Built with accessibility in mind

## 🎯 Demo Users

### Elder User
- **Email**: `elder@demo.com`
- **Password**: `demo123`
- **Features**: Create requests, track progress, manage profile

### Volunteer User  
- **Email**: `volunteer@demo.com`
- **Password**: `demo123`
- **Features**: Browse requests, accept tasks, manage availability

### Admin User
- **Email**: `admin@demo.com`
- **Password**: `demo123`
- **Features**: User management, analytics, system overview

## 🛠️ Tech Stack

- **Frontend**: React 18 + TypeScript
- **Styling**: Tailwind CSS
- **Routing**: React Router DOM
- **Icons**: Lucide React
- **Animations**: Framer Motion
- **Build Tool**: Vite

## 📦 Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd project-1
   ```

2. **Install dependencies**
   ```bash
   npm install
   ```

3. **Start the development server**
   ```bash
   npm run dev
   ```

4. **Open your browser**
   Navigate to `http://localhost:5173`

## 🎮 How to Use

1. **Login**: Use any of the demo credentials above
2. **Explore**: Navigate through different dashboards based on your role
3. **Create Requests**: Elders can create new support requests
4. **Browse Tasks**: Volunteers can browse and accept available tasks
5. **Track Progress**: Monitor request status and completion

## 📱 Features by Role

### Elder Dashboard
- Create new support requests
- Track existing requests
- Manage profile information
- Emergency assistance
- Message center

### Volunteer Dashboard  
- Browse available requests
- Accept and manage tasks
- Track completed work
- Manage availability
- Earn badges and recognition

### Admin Dashboard
- User management
- System analytics
- Request monitoring
- Volunteer verification

## 🔧 Development

### Project Structure
```
src/
├── components/     # Reusable UI components
├── contexts/       # React contexts for state management
├── hooks/          # Custom React hooks
├── pages/          # Page components
└── main.tsx        # Application entry point
```

### Key Components
- **AuthContext**: Handles user authentication and demo login
- **DataContext**: Manages request data and local storage
- **ErrorBoundary**: Catches and handles React errors gracefully
- **Responsive Design**: Mobile-first approach with Tailwind CSS

## 🎨 Styling

The application uses Tailwind CSS for styling with:
- **Responsive Design**: Mobile-first approach
- **Dark Mode**: Toggle between light and dark themes
- **Accessibility**: Proper contrast ratios and keyboard navigation
- **Modern UI**: Clean, professional interface

## 📊 Data Persistence

All data is stored in browser localStorage:
- **User Sessions**: Login state and user preferences
- **Request Data**: Support requests and their status
- **User Profiles**: Profile information and settings

## 🚀 Deployment

### Build for Production
```bash
npm run build
```

### Preview Production Build
```bash
npm run preview
```

## 🔒 Security Notes

This is a **demo application** with simulated authentication:
- No real backend API calls
- All data stored locally in browser
- Demo credentials for testing only
- Not suitable for production use

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

## 📄 License

This project is for demonstration purposes only.

---

**Note**: This is a frontend-only demo application. All functionality is simulated and data is stored locally in the browser.
