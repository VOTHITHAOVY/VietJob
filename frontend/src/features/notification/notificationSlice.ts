import { createSlice } from '@reduxjs/toolkit';

interface NotificationState {
  // TODO: define state shape
}

const initialState: NotificationState = {};

const notificationSlice = createSlice({
  name: 'notification',
  initialState,
  reducers: {
    // TODO: define reducers
  },
});

export default notificationSlice.reducer;
