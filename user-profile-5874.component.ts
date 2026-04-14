import { Component, Input } from '@angular/core';

@Component({
  selector: 'app-user-profile',
  templateUrl: './user-profile.component.html',
  styleUrls: ['./user-profile.component.css']
})
export class UserProfileComponent {
  @Input() user: {
    id: number;
    name: string;
    email: string;
    avatar?: string;
    bio?: string;
    location?: string;
    joinedDate?: Date;
  };

  constructor() {
    // Default user data for demonstration
    this.user = {
      id: 1,
      name: 'John Doe',
      email: 'john.doe@example.com',
      avatar: 'https://via.placeholder.com/150',
      bio: 'Software developer passionate about Angular and TypeScript.',
      location: 'San Francisco, CA',
      joinedDate: new Date('2023-01-15')
    };
  }
}
