import React from 'react';
import {
  Card,
  CardContent,
  CardActions,
  Typography,
  Button,
  Chip,
  Box,
} from '@mui/material';
import { Edit, Delete, Visibility } from '@mui/icons-material';
import { useNavigate } from 'react-router-dom';
import { useAuth } from '../context/AuthContext';

const PostCard = ({ post, onEdit, onDelete, showActions = true }) => {
  const navigate = useNavigate();
  const { user } = useAuth();

  const canEdit = user && (user.id === post.author_id || user.is_admin);

  const handleView = () => {
    navigate(`/posts/${post.id}`);
  };

  const formatDate = (dateString) => {
    return new Date(dateString).toLocaleDateString('en-US', {
      year: 'numeric',
      month: 'long',
      day: 'numeric',
    });
  };

  return (
    <Card sx={{ mb: 2, height: '100%', display: 'flex', flexDirection: 'column' }}>
      <CardContent sx={{ flexGrow: 1 }}>
        <Box sx={{ display: 'flex', justifyContent: 'space-between', alignItems: 'start', mb: 1 }}>
          <Typography variant="h6" component="h2" gutterBottom>
            {post.title}
          </Typography>
          {post.is_published ? (
            <Chip label="Published" color="success" size="small" />
          ) : (
            <Chip label="Draft" color="warning" size="small" />
          )}
        </Box>
        
        {post.summary && (
          <Typography variant="body2" color="text.secondary" paragraph>
            {post.summary}
          </Typography>
        )}
        
        <Typography variant="body2" color="text.secondary" paragraph>
          {post.content.length > 200 
            ? `${post.content.substring(0, 200)}...`
            : post.content
          }
        </Typography>
        
        <Box sx={{ mt: 2 }}>
          <Typography variant="caption" color="text.secondary">
            By {post.author?.full_name || 'Anonymous'} • {formatDate(post.created_at)}
          </Typography>
        </Box>
      </CardContent>
      
      {showActions && (
        <CardActions sx={{ justifyContent: 'space-between', px: 2, pb: 2 }}>
          <Button
            size="small"
            startIcon={<Visibility />}
            onClick={handleView}
          >
            View
          </Button>
          
          {canEdit && (
            <Box>
              <Button
                size="small"
                startIcon={<Edit />}
                onClick={() => onEdit && onEdit(post)}
                sx={{ mr: 1 }}
              >
                Edit
              </Button>
              <Button
                size="small"
                color="error"
                startIcon={<Delete />}
                onClick={() => onDelete && onDelete(post)}
              >
                Delete
              </Button>
            </Box>
          )}
        </CardActions>
      )}
    </Card>
  );
};

export default PostCard;