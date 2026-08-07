import { createSlice } from '@reduxjs/toolkit';

interface CompanyState {
  // TODO: define state shape
}

const initialState: CompanyState = {};

const companySlice = createSlice({
  name: 'company',
  initialState,
  reducers: {
    // TODO: define reducers
  },
});

export default companySlice.reducer;
