import { createSlice } from '@reduxjs/toolkit';

interface AuthState {
  // TODO: define state shape
}

const initialState: AuthState = {};

const authSlice = createSlice({
  name: 'auth',
  initialState,
  reducers: {
    // TODO: define reducers
  },
});

export default authSlice.reducer;
