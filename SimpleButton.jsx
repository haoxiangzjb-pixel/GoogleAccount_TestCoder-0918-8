import React from 'react';

const SimpleButton = ({ onClick, label }) => {
  return <button onClick={onClick}>{label}</button>;
};

export default SimpleButton;