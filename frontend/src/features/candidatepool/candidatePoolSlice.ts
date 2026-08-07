import { createSlice } from '@reduxjs/toolkit';

interface CandidatePoolState {
  // TODO: define state shape
}

const initialState: CandidatePoolState = {};

const candidatePoolSlice = createSlice({
  name: 'candidatePool',
  initialState,
  reducers: {
    // TODO: define reducers
  },
});

export default candidatePoolSlice.reducer;
