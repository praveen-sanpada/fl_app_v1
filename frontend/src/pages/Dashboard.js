import React, { useState, useEffect } from 'react';
import {
  Container,
  Typography,
  Grid,
  Button,
  Box,
  CircularProgress,
  Alert,
  Tabs,
  Tab,
  Paper,
} from '@mui/material';
import { Add, Edit, Delete } from '@mui/icons-material';
import { useNavigate } from 'react-router-dom';
import { postService } from '../services';
import PostCard from '../components/PostCard';
import toast from 'react-hot-toast';

const Dashboard = () => {
  const [posts, setPosts] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);
  const [tabValue, setTabValue] = useState(0);
  const navigate = useNavigate();

  useEffect(() => {
    fetchMyPosts();
  }, []);

  const fetchMyPosts = async () => {
    try {
      setLoading(true);
      const fetchedPosts = await postService.getMyPosts();
      setPosts(fetchedPosts);
      setError(null);
    } catch (err) {
      console.error('Error fetching posts:', err);
      setError('Failed to load your posts. Please try again.');
    } finally {
      setLoading(false);
    }
  };

  const handleEdit = (post) => {
    navigate(`/edit-post/${post.id}`);
  };

  const handleDelete = async (post) => {
    if (window.confirm(`Are you sure you want to delete "${post.title}"?`)) {
      try {
        await postService.deletePost(post.id);
        setPosts(posts.filter(p => p.id !== post.id));
        toast.success('Post deleted successfully');
      } catch (err) {
        console.error('Error deleting post:', err);
        toast.error('Failed to delete post');
      }
    }
  };

  const handleTabChange = (event, newValue) => {
    setTabValue(newValue);
  };

  const publishedPosts = posts.filter(post => post.is_published);
  const draftPosts = posts.filter(post => !post.is_published);

  const renderPosts = (postsToRender) => {
    if (postsToRender.length === 0) {
      const isDrafts = tabValue === 1;
      return (
        <Box textAlign="center" py={8}>
          <Typography variant="h6" color="text.secondary" gutterBottom>
            {isDrafts ? 'No drafts yet.' : 'No published posts yet.'}
          </Typography>
          <Button
            variant="contained"
            startIcon={<Add />}
            onClick={() => navigate('/create-post')}
            sx={{ mt: 2 }}
          >
            Create Your First Post
          </Button>
        </Box>
      );
    }

    return (
      <Grid container spacing={3}>
        {postsToRender.map((post) => (
          <Grid item xs={12} md={6} lg={4} key={post.id}>
            <PostCard
              post={post}
              onEdit={handleEdit}
              onDelete={handleDelete}
            />
          </Grid>
        ))}
      </Grid>
    );
  };

  if (loading) {
    return (
      <Container>
        <Box display="flex" justifyContent="center" alignItems="center" minHeight="60vh">
          <CircularProgress />
        </Box>
      </Container>
    );
  }

  if (error) {
    return (
      <Container>
        <Alert severity="error" sx={{ mt: 2 }}>
          {error}
          <Button onClick={fetchMyPosts} sx={{ ml: 2 }}>
            Retry
          </Button>
        </Alert>
      </Container>
    );
  }

  return (
    <Container maxWidth="lg">
      {/* Header */}
      <Box sx={{ mb: 4 }}>
        <Box sx={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', mb: 3 }}>
          <Typography variant="h4" component="h1">
            My Dashboard
          </Typography>
          <Button
            variant="contained"
            startIcon={<Add />}
            onClick={() => navigate('/create-post')}
          >
            Create Post
          </Button>
        </Box>

        {/* Stats */}
        <Grid container spacing={3} sx={{ mb: 4 }}>
          <Grid item xs={12} sm={4}>
            <Paper sx={{ p: 3, textAlign: 'center' }}>
              <Typography variant="h4" color="primary" gutterBottom>
                {posts.length}
              </Typography>
              <Typography variant="body1" color="text.secondary">
                Total Posts
              </Typography>
            </Paper>
          </Grid>
          <Grid item xs={12} sm={4}>
            <Paper sx={{ p: 3, textAlign: 'center' }}>
              <Typography variant="h4" color="success.main" gutterBottom>
                {publishedPosts.length}
              </Typography>
              <Typography variant="body1" color="text.secondary">
                Published
              </Typography>
            </Paper>
          </Grid>
          <Grid item xs={12} sm={4}>
            <Paper sx={{ p: 3, textAlign: 'center' }}>
              <Typography variant="h4" color="warning.main" gutterBottom>
                {draftPosts.length}
              </Typography>
              <Typography variant="body1" color="text.secondary">
                Drafts
              </Typography>
            </Paper>
          </Grid>
        </Grid>
      </Box>

      {/* Tabs */}
      <Paper sx={{ mb: 3 }}>
        <Tabs 
          value={tabValue} 
          onChange={handleTabChange} 
          aria-label="post tabs"
          sx={{ px: 2 }}
        >
          <Tab label={`All Posts (${posts.length})`} />
          <Tab label={`Published (${publishedPosts.length})`} />
          <Tab label={`Drafts (${draftPosts.length})`} />
        </Tabs>
      </Paper>

      {/* Posts */}
      {tabValue === 0 && renderPosts(posts)}
      {tabValue === 1 && renderPosts(publishedPosts)}
      {tabValue === 2 && renderPosts(draftPosts)}
    </Container>
  );
};

export default Dashboard;