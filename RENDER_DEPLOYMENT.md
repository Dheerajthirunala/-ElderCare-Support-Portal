# ElderCare Support Portal - Render Deployment Guide

This guide will help you deploy your ElderCare Support Portal to Render.com.

## Prerequisites

1. **GitHub Repository**: Your code must be in a GitHub repository
2. **Render Account**: Sign up at [render.com](https://render.com)
3. **MongoDB Atlas**: Your database is already configured

## Deployment Steps

### Option 1: Using Render.yaml (Recommended)

1. **Push to GitHub**:
   ```bash
   git add .
   git commit -m "Add Render deployment configuration"
   git push origin main
   ```

2. **Connect to Render**:
   - Go to [render.com](https://render.com) and sign in
   - Click "New" → "Blueprint"
   - Connect your GitHub repository
   - Select the repository containing your ElderCare project
   - Render will automatically detect the `render.yaml` file

3. **Configure Environment Variables**:
   - The render.yaml will automatically set most variables
   - You may need to manually set:
     - `MONGODB_URI`: Your MongoDB Atlas connection string
     - `JWT_SECRET`: A secure random string
     - `SESSION_SECRET`: Another secure random string

### Option 2: Manual Deployment

#### Deploy Backend (API)

1. **Create Web Service**:
   - Go to Render Dashboard
   - Click "New" → "Web Service"
   - Connect your GitHub repository
   - Configure:
     - **Name**: `eldercare-backend`
     - **Environment**: `Node`
     - **Build Command**: `cd backend && npm install`
     - **Start Command**: `cd backend && npm start`

2. **Set Environment Variables**:
   ```
   NODE_ENV=production
   PORT=10000
   MONGODB_URI=mongodb+srv://eldercare_admin:password@123@cluster0.tfgdp5j.mongodb.net/eldercare
   JWT_SECRET=your-super-secret-jwt-key-for-production
   SESSION_SECRET=your-super-secret-session-key-for-production
   CORS_ORIGIN=https://your-frontend-url.onrender.com
   ```

#### Deploy Frontend (Static Site)

1. **Create Static Site**:
   - Click "New" → "Static Site"
   - Connect your GitHub repository
   - Configure:
     - **Name**: `eldercare-frontend`
     - **Build Command**: `npm install && npm run build`
     - **Publish Directory**: `dist`

2. **Set Environment Variables**:
   ```
   VITE_API_URL=https://your-backend-url.onrender.com
   ```

## Important Configuration Updates

### Backend Environment Configuration

Your backend is configured to use:
- **Port**: 10000 (Render's default)
- **Health Check**: `/api/health` and `/health`
- **CORS**: Configured for production frontend URL

### Frontend Environment Configuration

Update your frontend to use the production API URL:
- **VITE_API_URL**: Points to your Render backend service

## Post-Deployment Checklist

1. **Test Health Endpoints**:
   - Backend: `https://your-backend-url.onrender.com/api/health`
   - Frontend: `https://your-frontend-url.onrender.com`

2. **Verify Database Connection**:
   - Check logs in Render dashboard
   - Ensure MongoDB Atlas allows connections from Render IPs

3. **Test Core Functionality**:
   - User registration/login
   - Dashboard access
   - API endpoints

## Troubleshooting

### Common Issues

1. **Build Failures**:
   - Check build logs in Render dashboard
   - Ensure all dependencies are in package.json
   - Verify Node.js version compatibility

2. **Database Connection Issues**:
   - Verify MongoDB Atlas connection string
   - Check IP whitelist in MongoDB Atlas (allow all: 0.0.0.0/0)
   - Ensure database user has proper permissions

3. **CORS Errors**:
   - Update CORS_ORIGIN in backend environment
   - Ensure frontend URL matches exactly

4. **Environment Variables**:
   - Double-check all required variables are set
   - Ensure no typos in variable names
   - Verify sensitive values are properly secured

## URLs After Deployment

- **Frontend**: `https://eldercare-frontend.onrender.com`
- **Backend API**: `https://eldercare-backend.onrender.com`
- **Health Check**: `https://eldercare-backend.onrender.com/api/health`

## Security Notes

- JWT_SECRET and SESSION_SECRET should be long, random strings
- Never commit sensitive environment variables to Git
- Use Render's environment variable management for secrets
- MongoDB Atlas connection string contains credentials

## Performance Optimization

- Render free tier has limitations (sleeps after 15 minutes of inactivity)
- Consider upgrading to paid tier for production use
- Monitor performance and logs through Render dashboard

## Support

If you encounter issues:
1. Check Render dashboard logs
2. Review this deployment guide
3. Consult Render documentation
4. Check MongoDB Atlas connection status
