import { Injectable } from '@angular/core';

export interface User {
  id: number;
  name: string;
  email: string;
}

@Injectable({
  providedIn: 'root'
})
export class UserService {
  private currentUser: User = {
    id: 1,
    name: 'John Doe',
    email: 'john.doe@example.com'
  };

  getCurrentUser(): string {
    return this.currentUser.name;
  }

  getUser(): User {
    return this.currentUser;
  }

  updateUser(name: string, email: string): void {
    this.currentUser.name = name;
    this.currentUser.email = email;
  }
}