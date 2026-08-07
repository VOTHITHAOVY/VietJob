import { createSlice } from '@reduxjs/toolkit';

interface CvState {
  // TODO: define state shape
}

const initialState: CvState = {};

const cvSlice = createSlice({
  name: 'cv',
  initialState,
  reducers: {
    // TODO: define reducers
  },
});

export default cvSlice.reducer;
