import React from 'react';
import { render, screen } from '@testing-library/react';
import MyComponent from './MyComponent';

describe('MyComponent', () => {
  test('renders title and children correctly', () => {
    const title = 'Test Title';
    const children = 'Test Content';
    
    render(<MyComponent title={title}>{children}</MyComponent>);
    
    // Check that the title is rendered
    expect(screen.getByText(title)).toBeInTheDocument();
    
    // Check that the children content is rendered
    expect(screen.getByText(children)).toBeInTheDocument();
  });

  test('has the correct CSS class', () => {
    render(<MyComponent title="Test" />);
    
    const component = screen.getByTestId('my-component');
    expect(component).toHaveClass('my-component');
  });

  test('renders without crashing with no children', () => {
    render(<MyComponent title="Test Title" />);
    
    expect(screen.getByText('Test Title')).toBeInTheDocument();
  });
});