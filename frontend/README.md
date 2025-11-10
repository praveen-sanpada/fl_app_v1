# Frontend Documentation

## Overview
This is the React.js frontend for the Wonderful App, featuring a modern, responsive UI built with Material-UI.

## Technology Stack
- React 18
- Material-UI (MUI)
- React Router DOM
- React Hook Form
- React Hot Toast
- Axios for API calls

## Project Structure

```
src/
├── components/          # Reusable components
│   ├── Navbar.js       # Navigation bar
│   ├── PostCard.js     # Post display component
│   └── ProtectedRoute.js # Route protection
├── pages/              # Page components
│   ├── Home.js         # Landing page
│   ├── Login.js        # Login page
│   ├── Register.js     # Registration page
│   ├── Dashboard.js    # User dashboard
│   ├── Posts.js        # All posts page
│   └── CreateEditPost.js # Post creation/editing
├── services/           # API services
│   ├── api.js          # Axios configuration
│   └── index.js        # Service exports
├── context/            # React context
│   └── AuthContext.js  # Authentication context
├── hooks/              # Custom hooks
├── App.js              # Main application
└── index.js            # Entry point
```

## Features

### Authentication
- User registration and login
- JWT token management
- Protected routes
- Automatic token refresh handling

### User Interface
- Responsive Material-UI design
- Dark/light theme support
- Professional navigation
- Loading states and error handling

### Post Management
- Create and edit posts
- Rich text content
- Draft and published states
- Search functionality

### Dashboard
- Personal post management
- Statistics overview
- User profile management

## Getting Started

### Prerequisites
- Node.js (v16 or higher)
- npm or yarn

### Installation
```bash
cd frontend
npm install
```

### Environment Configuration
Create a `.env` file:
```env
REACT_APP_API_URL=http://localhost:8000
```

### Development
```bash
npm start
```
The app will open at `http://localhost:3000`

### Building for Production
```bash
npm run build
```

## Component Documentation

### AuthContext
Provides authentication state management throughout the application.

**Usage:**
```jsx
import { useAuth } from '../context/AuthContext';

const MyComponent = () => {
  const { user, isAuthenticated, login, logout } = useAuth();
  // Use authentication state
};
```

### ProtectedRoute
Wraps components that require authentication.

**Usage:**
```jsx
<ProtectedRoute>
  <Dashboard />
</ProtectedRoute>
```

### PostCard
Displays post information in a card format.

**Props:**
- `post`: Post object
- `onEdit`: Edit handler function
- `onDelete`: Delete handler function
- `showActions`: Boolean to show/hide action buttons

### Navbar
Application navigation with authentication awareness.

**Features:**
- Responsive design
- User menu with dropdown
- Authentication state handling

## API Integration

### Service Layer
All API calls are centralized in the `services` directory.

**Example Usage:**
```jsx
import { authService, postService } from '../services';

// Login
const result = await authService.login(credentials);

// Get posts
const posts = await postService.getPosts();

// Create post
const newPost = await postService.createPost(postData);
```

### Error Handling
- Global error interceptors
- Toast notifications for user feedback
- Automatic token expiration handling

## Styling

### Material-UI Theme
Custom theme configuration with:
- Primary color: `#1976d2`
- Secondary color: `#dc004e`
- Custom typography weights

### Responsive Design
- Mobile-first approach
- Breakpoints: xs, sm, md, lg, xl
- Responsive grid system

## State Management

### Authentication State
Managed through React Context:
```jsx
const authState = {
  user: null,
  isAuthenticated: false,
  isLoading: true,
  error: null
};
```

### Form Handling
Using React Hook Form for form management:
- Form validation
- Error handling
- Performance optimization

## Routing

### Public Routes
- `/` - Home page
- `/login` - User login
- `/register` - User registration
- `/posts` - View all posts

### Protected Routes
- `/dashboard` - User dashboard
- `/my-posts` - User's posts
- `/create-post` - Create new post
- `/edit-post/:id` - Edit existing post

## Performance Optimizations

### Code Splitting
- Route-based code splitting
- Lazy loading of components

### Memoization
- React.memo for component optimization
- useMemo for expensive calculations
- useCallback for function memoization

## Testing

### Running Tests
```bash
npm test
```

### Test Structure
- Unit tests for components
- Integration tests for user flows
- API service tests

## Deployment

### Development Build
```bash
npm start
```

### Production Build
```bash
npm run build
```

### Docker Deployment
```bash
docker build -t wonderful-app-frontend .
docker run -p 3000:3000 wonderful-app-frontend
```

## Customization

### Adding New Pages
1. Create component in `src/pages/`
2. Add route in `App.js`
3. Update navigation if needed

### Styling Customization
1. Update theme in `App.js`
2. Use Material-UI's `sx` prop for component-specific styles
3. Create custom styled components when needed

### API Integration
1. Add service functions in `src/services/`
2. Use in components with proper error handling
3. Update loading states appropriately

## Browser Support
- Chrome (latest)
- Firefox (latest)
- Safari (latest)
- Edge (latest)

## Troubleshooting

### Common Issues

1. **CORS Errors**
   - Check backend CORS configuration
   - Verify API URL in environment variables

2. **Authentication Issues**
   - Clear localStorage tokens
   - Check token expiration
   - Verify backend authentication endpoints

3. **Build Errors**
   - Clear node_modules and reinstall
   - Check for dependency conflicts
   - Verify Node.js version

### Development Tips
- Use React Developer Tools for debugging
- Check Network tab for API call issues
- Use console.log sparingly in production
- Follow React best practices and hooks rules

## Contributing
1. Follow the existing code structure
2. Use Material-UI components when possible
3. Write tests for new components
4. Follow the established naming conventions