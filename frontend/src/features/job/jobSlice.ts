import { createSlice } from '@reduxjs/toolkit';

interface JobState {
  // TODO: define state shape
}

const initialState: JobState = {};

const jobSlice = createSlice({
  name: 'job',
  initialState,
  reducers: {
    // TODO: define reducers
  },
});

export default jobSlice.reducer;
