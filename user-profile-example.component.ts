import { Component } from '@angular/core';
import { UserProfile, UserProfileComponent } from './user-profile.component';

@Component({
  selector: 'app-user-profile-example',
  template: `
    <h1>User Profile Example</h1>
    <app-user-profile [user]="user"></app-user-profile>
  `,
  standalone: true,
  imports: [UserProfileComponent]
})
export class UserProfileExampleComponent {
  user: UserProfile = {
    id: 1,
    name: 'John Doe',
    email: 'john.doe@example.com',
    avatar: 'https://via.placeholder.com/150',
    bio: 'Software developer with a passion for web technologies. I enjoy creating user-friendly interfaces and solving complex problems.',
    joinDate: new Date('2022-01-15'),
    location: 'San Francisco, CA'
  };
}