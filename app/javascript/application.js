// Configure your import map in config/importmap.rb. Read more: https://github.com/rails/importmap-rails
import "@hotwired/turbo-rails"
import "controllers"

// Handle comment toggle functionality
document.addEventListener('turbo:load', function() {
  // Toggle comments section
  const commentToggleButtons = document.querySelectorAll('.comment-toggle-button');
  commentToggleButtons.forEach(button => {
    button.addEventListener('click', function() {
      const postId = this.dataset.postId;
      const commentsSection = document.getElementById('comments-' + postId);
      if (commentsSection) {
        if (commentsSection.style.display === 'none' || commentsSection.style.display === '') {
          commentsSection.style.display = 'block';
        } else {
          commentsSection.style.display = 'none';
        }
      }
    });
  });
});
