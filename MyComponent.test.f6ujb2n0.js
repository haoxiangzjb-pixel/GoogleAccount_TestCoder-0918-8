import React from 'react';
import { render, screen, fireEvent } from '@testing-library/react';
import MyComponent from './MyComponent';

describe('MyComponent', () => {
  test('renders component with correct name', () => {
    const mockOnClick = jest.fn();
    render(<MyComponent name="Test User" onClick={mockOnClick} />);
    
    expect(screen.getByText(/Hello, Test User!/i)).toBeInTheDocument();
    expect(screen.getByText(/Click me/i)).toBeInTheDocument();
  });

  test('calls onClick handler when button is clicked', () => {
    const mockOnClick = jest.fn();
    render(<MyComponent name="Test User" onClick={mockOnClick} />);
    
    const button = screen.getByText(/Click me/i);
    fireEvent.click(button);
    
    expect(mockOnClick).toHaveBeenCalledTimes(1);
  });
});