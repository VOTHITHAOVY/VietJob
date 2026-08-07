import { createSlice } from '@reduxjs/toolkit';

interface AdminState {
  // TODO: define state shape
}

const initialState: AdminState = {};

const adminSlice = createSlice({
  name: 'admin',
  initialState,
  reducers: {
    // TODO: define reducers
  },
});

export default adminSlice.reducer;
