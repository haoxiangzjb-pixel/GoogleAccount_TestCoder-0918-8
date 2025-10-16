import React from 'react';
import { render, screen } from '@testing-library/react';
import MyComponent from './MyComponent';

describe('MyComponent', () => {
  test('renders the name prop correctly', () => {
    render(<MyComponent name="World" />);
    
    const headingElement = screen.getByText(/Hello, World!/i);
    expect(headingElement).toBeInTheDocument();
  });

  test('renders children when provided', () => {
    render(
      <MyComponent name="Test">
        <span>Child content</span>
      </MyComponent>
    );
    
    const childElement = screen.getByText(/Child content/i);
    expect(childElement).toBeInTheDocument();
  });

  test('does not render children container when no children provided', () => {
    render(<MyComponent name="Test" />);
    
    const childContainer = screen.queryByTestId('child-container');
    expect(childContainer).not.toBeInTheDocument();
  });
});