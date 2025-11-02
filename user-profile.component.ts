import { Component, Input } from '@angular/core';

interface UserProfile {
  id: number;
  name: string;
  email: string;
  avatar?: string;
  bio?: string;
  joinDate: string;
  location?: string;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="profile-container">
      <div class="profile-card">
        <div class="profile-header">
          <img 
            [src]="user.avatar || 'https://via.placeholder.com/150'" 
            alt="{{user.name}}'s avatar" 
            class="profile-avatar">
          <div class="profile-basic-info">
            <h2>{{user.name}}</h2>
            <p class="email">{{user.email}}</p>
          </div>
        </div>
        
        <div class="profile-details">
          <div class="detail-item" *ngIf="user.bio">
            <strong>Bio:</strong>
            <span>{{user.bio}}</span>
          </div>
          
          <div class="detail-item" *ngIf="user.location">
            <strong>Location:</strong>
            <span>{{user.location}}</span>
          </div>
          
          <div class="detail-item">
            <strong>Member since:</strong>
            <span>{{user.joinDate | date}}</span>
          </div>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .profile-container {
      display: flex;
      justify-content: center;
      padding: 20px;
    }
    
    .profile-card {
      background: white;
      border-radius: 8px;
      box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
      padding: 20px;
      max-width: 400px;
      width: 100%;
    }
    
    .profile-header {
      display: flex;
      align-items: center;
      margin-bottom: 20px;
    }
    
    .profile-avatar {
      width: 80px;
      height: 80px;
      border-radius: 50%;
      object-fit: cover;
      margin-right: 15px;
    }
    
    .profile-basic-info h2 {
      margin: 0 0 5px 0;
      color: #333;
    }
    
    .email {
      color: #666;
      margin: 0;
    }
    
    .profile-details {
      display: flex;
      flex-direction: column;
    }
    
    .detail-item {
      display: flex;
      margin-bottom: 10px;
      flex-wrap: wrap;
    }
    
    .detail-item strong {
      width: 100px;
      color: #555;
    }
    
    .detail-item span {
      flex: 1;
      color: #333;
    }
  `]
})
export class UserProfileComponent {
  @Input() user!: UserProfile;
}