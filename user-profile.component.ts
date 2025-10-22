import { Component, Input } from '@angular/core';

export interface UserProfile {
  id: number;
  firstName: string;
  lastName: string;
  email: string;
  avatar?: string;
  bio?: string;
  joinDate: Date;
  isActive: boolean;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="profile-container">
      <div class="profile-header">
        <img 
          [src]="user.avatar || 'https://via.placeholder.com/150'" 
          [alt]="'Profile of ' + user.firstName + ' ' + user.lastName"
          class="profile-avatar">
        <div class="profile-basic-info">
          <h2>{{ user.firstName }} {{ user.lastName }}</h2>
          <p class="email">{{ user.email }}</p>
          <p class="status" [class.active]="user.isActive" [class.inactive]="!user.isActive">
            {{ user.isActive ? 'Active' : 'Inactive' }}
          </p>
        </div>
      </div>
      
      <div class="profile-details">
        <div class="detail-item">
          <label>User ID:</label>
          <span>{{ user.id }}</span>
        </div>
        
        <div class="detail-item">
          <label>Member since:</label>
          <span>{{ user.joinDate | date:'mediumDate' }}</span>
        </div>
        
        <div class="detail-item bio" *ngIf="user.bio">
          <label>About:</label>
          <p>{{ user.bio }}</p>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .profile-container {
      max-width: 500px;
      margin: 20px auto;
      border: 1px solid #ddd;
      border-radius: 8px;
      padding: 20px;
      font-family: Arial, sans-serif;
      box-shadow: 0 2px 10px rgba(0,0,0,0.1);
    }
    
    .profile-header {
      display: flex;
      align-items: center;
      margin-bottom: 20px;
      padding-bottom: 20px;
      border-bottom: 1px solid #eee;
    }
    
    .profile-avatar {
      width: 100px;
      height: 100px;
      border-radius: 50%;
      object-fit: cover;
      margin-right: 20px;
    }
    
    .profile-basic-info h2 {
      margin: 0 0 5px 0;
      color: #333;
    }
    
    .email {
      color: #666;
      margin: 0 0 8px 0;
    }
    
    .status {
      padding: 4px 10px;
      border-radius: 12px;
      font-size: 0.85em;
      font-weight: bold;
    }
    
    .status.active {
      background-color: #d4edda;
      color: #155724;
    }
    
    .status.inactive {
      background-color: #f8d7da;
      color: #721c24;
    }
    
    .profile-details {
      display: flex;
      flex-direction: column;
    }
    
    .detail-item {
      display: flex;
      margin-bottom: 12px;
    }
    
    .detail-item label {
      font-weight: bold;
      min-width: 120px;
      color: #555;
    }
    
    .detail-item span, .detail-item p {
      flex: 1;
      margin: 0;
      color: #333;
    }
    
    .bio p {
      margin-top: 5px;
    }
  `]
})
export class UserProfileComponent {
  @Input() user!: UserProfile;
}