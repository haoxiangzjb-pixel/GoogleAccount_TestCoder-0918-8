import { render, screen, fireEvent } from '@testing-library/react';
import SimpleButton from './SimpleButton';

describe('SimpleButton', () => {
  test('renders the button with the correct label', () => {
    const label = 'Click Me';
    render(<SimpleButton label={label} onClick={() => {}} />);
    expect(screen.getByText(label)).toBeInTheDocument();
  });

  test('calls the onClick handler when clicked', () => {
    const mockOnClick = jest.fn();
    render(<SimpleButton label="Test Button" onClick={mockOnClick} />);
    fireEvent.click(screen.getByText('Test Button'));
    expect(mockOnClick).toHaveBeenCalledTimes(1);
  });
});