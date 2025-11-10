import React, { useState, useEffect } from 'react';
import {
  Container,
  Paper,
  TextField,
  Button,
  Typography,
  Box,
  FormControlLabel,
  Switch,
  Alert,
} from '@mui/material';
import { useForm } from 'react-hook-form';
import { useNavigate, useParams } from 'react-router-dom';
import { postService } from '../services';
import toast from 'react-hot-toast';

const CreateEditPost = () => {
  const [isLoading, setIsLoading] = useState(false);
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState(null);
  const navigate = useNavigate();
  const { id } = useParams();
  const isEditing = !!id;

  const {
    register,
    handleSubmit,
    formState: { errors },
    setValue,
    watch,
  } = useForm({
    defaultValues: {
      title: '',
      content: '',
      summary: '',
      is_published: false,
    },
  });

  const watchedFields = watch();

  useEffect(() => {
    if (isEditing) {
      fetchPost();
    }
  }, [id, isEditing]);

  const fetchPost = async () => {
    try {
      setLoading(true);
      const post = await postService.getPost(id);
      setValue('title', post.title);
      setValue('content', post.content);
      setValue('summary', post.summary || '');
      setValue('is_published', post.is_published);
      setError(null);
    } catch (err) {
      console.error('Error fetching post:', err);
      setError('Failed to load post. Please try again.');
    } finally {
      setLoading(false);
    }
  };

  const onSubmit = async (data) => {
    setIsLoading(true);
    try {
      if (isEditing) {
        await postService.updatePost(id, data);
        toast.success('Post updated successfully!');
      } else {
        await postService.createPost(data);
        toast.success('Post created successfully!');
      }
      navigate('/my-posts');
    } catch (err) {
      console.error('Error saving post:', err);
      const errorMessage = err.response?.data?.detail || `Failed to ${isEditing ? 'update' : 'create'} post`;
      toast.error(errorMessage);
    } finally {
      setIsLoading(false);
    }
  };

  if (loading) {
    return (
      <Container>
        <Box display="flex" justifyContent="center" alignItems="center" minHeight="60vh">
          <Typography>Loading post...</Typography>
        </Box>
      </Container>
    );
  }

  if (error) {
    return (
      <Container>
        <Alert severity="error" sx={{ mt: 2 }}>
          {error}
          <Button onClick={() => navigate('/posts')} sx={{ ml: 2 }}>
            Go Back
          </Button>
        </Alert>
      </Container>
    );
  }

  return (
    <Container component="main" maxWidth="md">
      <Box sx={{ mt: 4, mb: 4 }}>
        <Paper elevation={3} sx={{ padding: 4 }}>
          <Typography component="h1" variant="h4" align="center" gutterBottom>
            {isEditing ? 'Edit Post' : 'Create New Post'}
          </Typography>

          <Box component="form" onSubmit={handleSubmit(onSubmit)}>
            <TextField
              margin="normal"
              required
              fullWidth
              id="title"
              label="Post Title"
              name="title"
              autoFocus
              {...register('title', {
                required: 'Title is required',
                minLength: {
                  value: 3,
                  message: 'Title must be at least 3 characters',
                },
                maxLength: {
                  value: 200,
                  message: 'Title must be less than 200 characters',
                },
              })}
              error={!!errors.title}
              helperText={errors.title?.message}
            />

            <TextField
              margin="normal"
              fullWidth
              id="summary"
              label="Summary (Optional)"
              name="summary"
              multiline
              rows={2}
              placeholder="A brief summary of your post..."
              {...register('summary', {
                maxLength: {
                  value: 500,
                  message: 'Summary must be less than 500 characters',
                },
              })}
              error={!!errors.summary}
              helperText={
                errors.summary?.message || 
                `${watchedFields.summary?.length || 0}/500 characters`
              }
            />

            <TextField
              margin="normal"
              required
              fullWidth
              id="content"
              label="Content"
              name="content"
              multiline
              rows={10}
              placeholder="Write your post content here..."
              {...register('content', {
                required: 'Content is required',
                minLength: {
                  value: 10,
                  message: 'Content must be at least 10 characters',
                },
              })}
              error={!!errors.content}
              helperText={
                errors.content?.message || 
                `${watchedFields.content?.length || 0} characters`
              }
            />

            <FormControlLabel
              control={
                <Switch
                  {...register('is_published')}
                  checked={watchedFields.is_published}
                />
              }
              label="Publish immediately"
              sx={{ mt: 2, mb: 2 }}
            />

            <Box sx={{ mt: 3, display: 'flex', gap: 2 }}>
              <Button
                type="submit"
                variant="contained"
                disabled={isLoading}
                fullWidth
              >
                {isLoading 
                  ? (isEditing ? 'Updating...' : 'Creating...') 
                  : (isEditing ? 'Update Post' : 'Create Post')
                }
              </Button>
              
              <Button
                variant="outlined"
                onClick={() => navigate('/my-posts')}
                fullWidth
              >
                Cancel
              </Button>
            </Box>
          </Box>
        </Paper>
      </Box>
    </Container>
  );
};

export default CreateEditPost;