import { createSlice } from '@reduxjs/toolkit';

interface ApplicationState {
  // TODO: define state shape
}

const initialState: ApplicationState = {};

const applicationSlice = createSlice({
  name: 'application',
  initialState,
  reducers: {
    // TODO: define reducers
  },
});

export default applicationSlice.reducer;
