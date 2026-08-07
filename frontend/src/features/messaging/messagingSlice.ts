import { createSlice } from '@reduxjs/toolkit';

interface MessagingState {
  // TODO: define state shape
}

const initialState: MessagingState = {};

const messagingSlice = createSlice({
  name: 'messaging',
  initialState,
  reducers: {
    // TODO: define reducers
  },
});

export default messagingSlice.reducer;
