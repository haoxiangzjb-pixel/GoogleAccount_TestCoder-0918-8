import { Component, OnInit } from '@angular/core';
import { UserService } from './user.service';

@Component({
  selector: 'app-product',
  template: `
    <div>
      <h2>Product List</h2>
      <ul>
        <li *ngFor="let product of products">
          {{ product.name }} - {{ product.price | currency }}
        </li>
      </ul>
      <p>Current User: {{ currentUser }}</p>
    </div>
  `,
  styles: []
})
export class ProductComponent implements OnInit {
  products = [
    { name: 'Laptop', price: 999.99 },
    { name: 'Mouse', price: 29.99 },
    { name: 'Keyboard', price: 79.99 }
  ];
  currentUser = '';

  constructor(private userService: UserService) {}

  ngOnInit() {
    this.currentUser = this.userService.getCurrentUser();
  }
}