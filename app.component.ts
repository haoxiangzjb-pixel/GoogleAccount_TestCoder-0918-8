import { Component } from '@angular/core';
import { UserProfile } from './user-profile.component';

@Component({
  selector: 'app-root',
  template: `
    <div class="app">
      <h1>User Profile Example</h1>
      <app-user-profile [user]="userProfile"></app-user-profile>
    </div>
  `,
  styles: [`
    .app {
      padding: 20px;
    }
    
    h1 {
      text-align: center;
      color: #333;
    }
  `]
})
export class AppComponent {
  userProfile: UserProfile = {
    id: 1,
    name: 'John Doe',
    email: 'john.doe@example.com',
    phone: '+1 (555) 123-4567',
    address: '123 Main St, New York, NY',
    avatar: 'https://via.placeholder.com/80',
    bio: 'Software developer with 5 years of experience specializing in Angular and TypeScript.'
  };
}