import { Component } from '@angular/core';

export interface User {
  id: number;
  name: string;
  email: string;
  avatar?: string; // Optional property
  createdAt?: Date;
  lastLogin?: Date;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="profile-container">
      <h2>User Profile</h2>
      <div *ngIf="user; else noUser">
        <img *ngIf="user.avatar" [src]="user.avatar" [alt]="'Avatar for ' + user.name" class="avatar">
        <h3>{{ user.name }}</h3>
        <p>Email: {{ user.email }}</p>
        <p>ID: {{ user.id }}</p>
        <p *ngIf="user.createdAt">Created: {{ user.createdAt | dateFormat }}</p>
        <p *ngIf="user.lastLogin">Last Login: {{ user.lastLogin | dateFormat:'dd/MM/yyyy HH:mm' }}</p>
      </div>
      <ng-template #noUser>
        <p>No user data available.</p>
      </ng-template>
    </div>
  `,
  styles: [`
    .profile-container {
      max-width: 400px;
      margin: 20px auto;
      padding: 20px;
      border: 1px solid #ddd;
      border-radius: 8px;
      box-shadow: 0 2px 4px rgba(0,0,0,0.1);
    }
    .avatar {
      width: 100px;
      height: 100px;
      border-radius: 50%;
      object-fit: cover;
      display: block;
      margin: 0 auto 15px;
    }
  `]
})
export class UserProfileComponent {
  // Example user data, replace with real data source
  user: User | undefined = {
    id: 1,
    name: 'John Doe',
    email: 'john.doe@example.com',
    avatar: 'https://via.placeholder.com/100', // Placeholder image
    createdAt: new Date('2023-01-15'),
    lastLogin: new Date('2023-10-20T14:30:00')
  };
}