import React from 'react';
import {
  Container,
  Typography,
  Button,
  Box,
  Paper,
  Grid,
  Card,
  CardContent,
} from '@mui/material';
import { useNavigate } from 'react-router-dom';
import { useAuth } from '../context/AuthContext';
import {
  Create,
  Article,
  People,
  TrendingUp,
} from '@mui/icons-material';

const Home = () => {
  const navigate = useNavigate();
  const { isAuthenticated, user } = useAuth();

  const features = [
    {
      title: 'Create Posts',
      description: 'Share your thoughts and ideas with the community',
      icon: <Create sx={{ fontSize: 40, color: 'primary.main' }} />,
      action: () => navigate('/create-post'),
      buttonText: 'Create Post',
    },
    {
      title: 'Read Articles',
      description: 'Discover amazing content from other users',
      icon: <Article sx={{ fontSize: 40, color: 'success.main' }} />,
      action: () => navigate('/posts'),
      buttonText: 'Browse Posts',
    },
    {
      title: 'Connect',
      description: 'Build a network with fellow writers and readers',
      icon: <People sx={{ fontSize: 40, color: 'info.main' }} />,
      action: () => navigate('/users'),
      buttonText: 'Explore Users',
    },
    {
      title: 'Track Progress',
      description: 'Monitor your writing journey and engagement',
      icon: <TrendingUp sx={{ fontSize: 40, color: 'warning.main' }} />,
      action: () => navigate('/dashboard'),
      buttonText: 'View Dashboard',
    },
  ];

  return (
    <Container maxWidth="lg">
      {/* Hero Section */}
      <Paper
        sx={{
          p: 6,
          mb: 6,
          background: 'linear-gradient(135deg, #667eea 0%, #764ba2 100%)',
          color: 'white',
          textAlign: 'center',
        }}
      >
        <Typography variant="h2" component="h1" gutterBottom>
          Welcome to Wonderful App
        </Typography>
        <Typography variant="h5" paragraph>
          A beautiful platform to share your thoughts, connect with others, and discover amazing content
        </Typography>
        {isAuthenticated ? (
          <Box sx={{ mt: 4 }}>
            <Typography variant="h6" gutterBottom>
              Hello, {user?.full_name}! 👋
            </Typography>
            <Button
              variant="contained"
              size="large"
              onClick={() => navigate('/dashboard')}
              sx={{ 
                mt: 2,
                backgroundColor: 'rgba(255, 255, 255, 0.2)',
                '&:hover': {
                  backgroundColor: 'rgba(255, 255, 255, 0.3)',
                }
              }}
            >
              Go to Dashboard
            </Button>
          </Box>
        ) : (
          <Box sx={{ mt: 4 }}>
            <Button
              variant="contained"
              size="large"
              onClick={() => navigate('/register')}
              sx={{ 
                mr: 2,
                backgroundColor: 'rgba(255, 255, 255, 0.2)',
                '&:hover': {
                  backgroundColor: 'rgba(255, 255, 255, 0.3)',
                }
              }}
            >
              Get Started
            </Button>
            <Button
              variant="outlined"
              size="large"
              onClick={() => navigate('/login')}
              sx={{ 
                color: 'white',
                borderColor: 'white',
                '&:hover': {
                  borderColor: 'white',
                  backgroundColor: 'rgba(255, 255, 255, 0.1)',
                }
              }}
            >
              Sign In
            </Button>
          </Box>
        )}
      </Paper>

      {/* Features Section */}
      <Typography variant="h4" component="h2" gutterBottom align="center" sx={{ mb: 4 }}>
        What You Can Do
      </Typography>
      
      <Grid container spacing={3} sx={{ mb: 6 }}>
        {features.map((feature, index) => (
          <Grid item xs={12} md={6} key={index}>
            <Card sx={{ height: '100%', display: 'flex', flexDirection: 'column' }}>
              <CardContent sx={{ flexGrow: 1, textAlign: 'center', p: 4 }}>
                <Box sx={{ mb: 2 }}>
                  {feature.icon}
                </Box>
                <Typography variant="h5" component="h3" gutterBottom>
                  {feature.title}
                </Typography>
                <Typography variant="body1" color="text.secondary" paragraph>
                  {feature.description}
                </Typography>
                <Button
                  variant="contained"
                  onClick={feature.action}
                  disabled={!isAuthenticated && feature.buttonText !== 'Browse Posts'}
                  sx={{ mt: 2 }}
                >
                  {feature.buttonText}
                </Button>
              </CardContent>
            </Card>
          </Grid>
        ))}
      </Grid>

      {/* Stats Section */}
      <Paper sx={{ p: 4, textAlign: 'center', backgroundColor: '#f5f5f5' }}>
        <Typography variant="h4" gutterBottom>
          Join Our Growing Community
        </Typography>
        <Typography variant="body1" color="text.secondary">
          Start your journey today and become part of something wonderful!
        </Typography>
        {!isAuthenticated && (
          <Button
            variant="contained"
            size="large"
            onClick={() => navigate('/register')}
            sx={{ mt: 3 }}
          >
            Join Now
          </Button>
        )}
      </Paper>
    </Container>
  );
};

export default Home;