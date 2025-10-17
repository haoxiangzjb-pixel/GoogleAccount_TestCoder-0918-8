import { Component, OnInit } from '@angular/core';

interface User {
  id: number;
  name: string;
  email: string;
  username: string;
  phone: string;
  website: string;
  address?: {
    street: string;
    suite: string;
    city: string;
    zipcode: string;
  };
  company?: {
    name: string;
    catchPhrase: string;
    bs: string;
  };
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="profile-container">
      <div class="profile-header">
        <h2>User Profile</h2>
      </div>
      
      <div class="profile-card" *ngIf="user">
        <div class="profile-info">
          <h3>{{ user.name }}</h3>
          <p><strong>Username:</strong> {{ user.username }}</p>
          <p><strong>Email:</strong> <a href="mailto:{{ user.email }}">{{ user.email }}</a></p>
          <p><strong>Phone:</strong> {{ user.phone }}</p>
          <p><strong>Website:</strong> <a href="http://{{ user.website }}" target="_blank">{{ user.website }}</a></p>
          
          <div class="address" *ngIf="user.address">
            <h4>Address</h4>
            <p>{{ user.address.street }}, {{ user.address.suite }}</p>
            <p>{{ user.address.city }}, {{ user.address.zipcode }}</p>
          </div>
          
          <div class="company" *ngIf="user.company">
            <h4>Company</h4>
            <p>{{ user.company.name }}</p>
            <p>{{ user.company.catchPhrase }}</p>
            <p>{{ user.company.bs }}</p>
          </div>
        </div>
      </div>
      
      <div *ngIf="!user" class="loading">
        Loading user profile...
      </div>
    </div>
  `,
  styles: [`
    .profile-container {
      max-width: 600px;
      margin: 20px auto;
      padding: 20px;
      font-family: Arial, sans-serif;
    }
    
    .profile-header {
      text-align: center;
      margin-bottom: 20px;
    }
    
    .profile-card {
      border: 1px solid #ddd;
      border-radius: 8px;
      padding: 20px;
      background-color: #f9f9f9;
      box-shadow: 0 2px 4px rgba(0,0,0,0.1);
    }
    
    .profile-info h3 {
      margin-top: 0;
      color: #333;
    }
    
    .profile-info p {
      margin: 8px 0;
      line-height: 1.5;
    }
    
    .address, .company {
      margin-top: 15px;
      padding-top: 15px;
      border-top: 1px solid #eee;
    }
    
    .address h4, .company h4 {
      margin-bottom: 8px;
      color: #555;
    }
    
    .loading {
      text-align: center;
      padding: 20px;
      color: #666;
    }
  `]
})
export class UserProfileComponent implements OnInit {
  user: User | null = null;

  ngOnInit(): void {
    // Simulating loading user data (in a real app, this would come from a service)
    this.loadUserProfile();
  }

  loadUserProfile(): void {
    // Mock user data - in a real application, this would come from an API
    this.user = {
      id: 1,
      name: 'John Doe',
      email: 'john.doe@example.com',
      username: 'johndoe',
      phone: '+1-202-555-0104',
      website: 'johndoe.example.com',
      address: {
        street: 'Kulas Light',
        suite: 'Apt. 556',
        city: 'Gwenborough',
        zipcode: '92998-3874'
      },
      company: {
        name: 'Romaguera-Crona',
        catchPhrase: 'Multi-layered client-server neural-net',
        bs: 'harness real-time e-markets'
      }
    };
  }
}