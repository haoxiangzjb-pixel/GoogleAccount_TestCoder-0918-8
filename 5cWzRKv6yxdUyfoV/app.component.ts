import { Component } from '@angular/core';

@Component({
  selector: 'app-root',
  template: `
    <h1>{{ title }}</h1>
    <app-product></app-product>
  `,
  styles: []
})
export class AppComponent {
  title = 'Angular Module Example';
}