import { createSlice } from '@reduxjs/toolkit';

interface PaymentState {
  // TODO: define state shape
}

const initialState: PaymentState = {};

const paymentSlice = createSlice({
  name: 'payment',
  initialState,
  reducers: {
    // TODO: define reducers
  },
});

export default paymentSlice.reducer;
