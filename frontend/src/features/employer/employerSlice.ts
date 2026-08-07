import { createSlice } from '@reduxjs/toolkit';

interface EmployerState {
  // TODO: define state shape
}

const initialState: EmployerState = {};

const employerSlice = createSlice({
  name: 'employer',
  initialState,
  reducers: {
    // TODO: define reducers
  },
});

export default employerSlice.reducer;
