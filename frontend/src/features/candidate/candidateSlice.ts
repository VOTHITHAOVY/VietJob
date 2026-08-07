import { createSlice } from '@reduxjs/toolkit';

interface CandidateState {
  // TODO: define state shape
}

const initialState: CandidateState = {};

const candidateSlice = createSlice({
  name: 'candidate',
  initialState,
  reducers: {
    // TODO: define reducers
  },
});

export default candidateSlice.reducer;
