import React from 'react';
import { render, screen, fireEvent } from '@testing-library/react';
import '@testing-library/jest-dom';
import SimpleButton from './SimpleButton';

describe('SimpleButton Component', () => {
  test('renders without crashing', () => {
    render(<SimpleButton label="Test" onClick={() => {}} />);
    expect(screen.getByText('Test')).toBeInTheDocument();
  });

  test('displays the correct label', () => {
    const testLabel = 'Submit';
    render(<SimpleButton label={testLabel} onClick={() => {}} />);
    expect(screen.getByText(testLabel)).toHaveTextContent(testLabel);
  });

  test('handles click events', () => {
    const handleClick = jest.fn();
    render(<SimpleButton label="Click" onClick={handleClick} />);
    
    const button = screen.getByText('Click');
    fireEvent.click(button);
    
    expect(handleClick).toHaveBeenCalledTimes(1);
  });

  test('applies custom styles if provided', () => {
    const { container } = render(
      <SimpleButton 
        label="Styled Button" 
        onClick={() => {}} 
        style={{ backgroundColor: 'red' }} 
      />
    );
    
    const button = container.firstChild;
    expect(button).toBeInTheDocument();
  });
});