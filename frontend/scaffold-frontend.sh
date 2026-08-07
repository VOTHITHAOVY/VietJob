#!/usr/bin/env bash
# Script tu dong tao khung thu muc + file rong cho frontend VietJob (React + TS)
# Chay TU BEN TRONG thu muc frontend/ (ngang hang package.json)
set -e
SRC_ROOT="src"

if [ ! -f "package.json" ]; then
  echo "LOI: khong thay package.json. Hay chay script nay tu ben trong thu muc frontend/"
  exit 1
fi

echo "Dang tao khung thu muc + file rong cho frontend..."

mkdir -p "$SRC_ROOT/app"
cat > "$SRC_ROOT/app/store.ts" << 'TSEOF'
import { configureStore } from '@reduxjs/toolkit';

export const store = configureStore({
  reducer: {
    // TODO: gan cac slice vao day
  },
});

export type RootState = ReturnType<typeof store.getState>;
export type AppDispatch = typeof store.dispatch;
TSEOF

mkdir -p "$SRC_ROOT/app"
cat > "$SRC_ROOT/app/router.tsx" << 'TSEOF'
// TODO: khai bao react-router routes o day
export default function AppRouter() {
  return null;
}
TSEOF

mkdir -p "$SRC_ROOT/app"
cat > "$SRC_ROOT/app/queryClient.ts" << 'TSEOF'
// TODO: define queryClient constants
export const QUERYCLIENT = {};
TSEOF

mkdir -p "$SRC_ROOT/shared/components"
cat > "$SRC_ROOT/shared/components/Button.tsx" << 'TSEOF'
export default function Button() {
  return (
    <div>
      {/* TODO: implement Button */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/shared/components"
cat > "$SRC_ROOT/shared/components/Input.tsx" << 'TSEOF'
export default function Input() {
  return (
    <div>
      {/* TODO: implement Input */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/shared/components"
cat > "$SRC_ROOT/shared/components/Modal.tsx" << 'TSEOF'
export default function Modal() {
  return (
    <div>
      {/* TODO: implement Modal */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/shared/components"
cat > "$SRC_ROOT/shared/components/Table.tsx" << 'TSEOF'
export default function Table() {
  return (
    <div>
      {/* TODO: implement Table */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/shared/components"
cat > "$SRC_ROOT/shared/components/Badge.tsx" << 'TSEOF'
export default function Badge() {
  return (
    <div>
      {/* TODO: implement Badge */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/shared/components"
cat > "$SRC_ROOT/shared/components/Card.tsx" << 'TSEOF'
export default function Card() {
  return (
    <div>
      {/* TODO: implement Card */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/shared/components"
cat > "$SRC_ROOT/shared/components/Spinner.tsx" << 'TSEOF'
export default function Spinner() {
  return (
    <div>
      {/* TODO: implement Spinner */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/shared/components"
cat > "$SRC_ROOT/shared/components/Pagination.tsx" << 'TSEOF'
export default function Pagination() {
  return (
    <div>
      {/* TODO: implement Pagination */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/shared/components"
cat > "$SRC_ROOT/shared/components/Avatar.tsx" << 'TSEOF'
export default function Avatar() {
  return (
    <div>
      {/* TODO: implement Avatar */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/shared/components"
cat > "$SRC_ROOT/shared/components/Toast.tsx" << 'TSEOF'
export default function Toast() {
  return (
    <div>
      {/* TODO: implement Toast */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/shared/hooks"
cat > "$SRC_ROOT/shared/hooks/useAuth.ts" << 'TSEOF'
export function useAuth() {
  // TODO: implement
}
TSEOF

mkdir -p "$SRC_ROOT/shared/hooks"
cat > "$SRC_ROOT/shared/hooks/useDebounce.ts" << 'TSEOF'
export function useDebounce() {
  // TODO: implement
}
TSEOF

mkdir -p "$SRC_ROOT/shared/hooks"
cat > "$SRC_ROOT/shared/hooks/useLocalStorage.ts" << 'TSEOF'
export function useLocalStorage() {
  // TODO: implement
}
TSEOF

mkdir -p "$SRC_ROOT/shared/hooks"
cat > "$SRC_ROOT/shared/hooks/useMediaQuery.ts" << 'TSEOF'
export function useMediaQuery() {
  // TODO: implement
}
TSEOF

mkdir -p "$SRC_ROOT/shared/hooks"
cat > "$SRC_ROOT/shared/hooks/useToast.ts" << 'TSEOF'
export function useToast() {
  // TODO: implement
}
TSEOF

mkdir -p "$SRC_ROOT/shared/hooks"
cat > "$SRC_ROOT/shared/hooks/useTokenRefresh.ts" << 'TSEOF'
export function useTokenRefresh() {
  // TODO: implement
}
TSEOF

mkdir -p "$SRC_ROOT/shared/hooks"
cat > "$SRC_ROOT/shared/hooks/useWebSocket.ts" << 'TSEOF'
export function useWebSocket() {
  // TODO: implement
}
TSEOF

mkdir -p "$SRC_ROOT/shared/utils"
cat > "$SRC_ROOT/shared/utils/formatDate.ts" << 'TSEOF'
export function formatDate() {
  // TODO: implement
}
TSEOF

mkdir -p "$SRC_ROOT/shared/utils"
cat > "$SRC_ROOT/shared/utils/formatCurrency.ts" << 'TSEOF'
export function formatCurrency() {
  // TODO: implement
}
TSEOF

mkdir -p "$SRC_ROOT/shared/utils"
cat > "$SRC_ROOT/shared/utils/formatSalary.ts" << 'TSEOF'
export function formatSalary() {
  // TODO: implement
}
TSEOF

mkdir -p "$SRC_ROOT/shared/utils"
cat > "$SRC_ROOT/shared/utils/cn.ts" << 'TSEOF'
export function cn() {
  // TODO: implement
}
TSEOF

mkdir -p "$SRC_ROOT/shared/types"
cat > "$SRC_ROOT/shared/types/api.ts" << 'TSEOF'
export interface Api {
  // TODO: define fields
}
TSEOF

mkdir -p "$SRC_ROOT/shared/types"
cat > "$SRC_ROOT/shared/types/auth.ts" << 'TSEOF'
export interface Auth {
  // TODO: define fields
}
TSEOF

mkdir -p "$SRC_ROOT/shared/types"
cat > "$SRC_ROOT/shared/types/candidate.ts" << 'TSEOF'
export interface Candidate {
  // TODO: define fields
}
TSEOF

mkdir -p "$SRC_ROOT/shared/types"
cat > "$SRC_ROOT/shared/types/cv.ts" << 'TSEOF'
export interface Cv {
  // TODO: define fields
}
TSEOF

mkdir -p "$SRC_ROOT/shared/types"
cat > "$SRC_ROOT/shared/types/job.ts" << 'TSEOF'
export interface Job {
  // TODO: define fields
}
TSEOF

mkdir -p "$SRC_ROOT/shared/types"
cat > "$SRC_ROOT/shared/types/application.ts" << 'TSEOF'
export interface Application {
  // TODO: define fields
}
TSEOF

mkdir -p "$SRC_ROOT/shared/types"
cat > "$SRC_ROOT/shared/types/company.ts" << 'TSEOF'
export interface Company {
  // TODO: define fields
}
TSEOF

mkdir -p "$SRC_ROOT/shared/types"
cat > "$SRC_ROOT/shared/types/candidatepool.ts" << 'TSEOF'
export interface Candidatepool {
  // TODO: define fields
}
TSEOF

mkdir -p "$SRC_ROOT/shared/types"
cat > "$SRC_ROOT/shared/types/messaging.ts" << 'TSEOF'
export interface Messaging {
  // TODO: define fields
}
TSEOF

mkdir -p "$SRC_ROOT/shared/types"
cat > "$SRC_ROOT/shared/types/payment.ts" << 'TSEOF'
export interface Payment {
  // TODO: define fields
}
TSEOF

mkdir -p "$SRC_ROOT/shared/types"
cat > "$SRC_ROOT/shared/types/notification.ts" << 'TSEOF'
export interface Notification {
  // TODO: define fields
}
TSEOF

mkdir -p "$SRC_ROOT/shared/types"
cat > "$SRC_ROOT/shared/types/moderation.ts" << 'TSEOF'
export interface Moderation {
  // TODO: define fields
}
TSEOF

mkdir -p "$SRC_ROOT/shared/schemas"
cat > "$SRC_ROOT/shared/schemas/authSchema.ts" << 'TSEOF'
import { z } from 'zod';

export const authSchema = z.object({
  // TODO: define validation rules
});
TSEOF

mkdir -p "$SRC_ROOT/shared/schemas"
cat > "$SRC_ROOT/shared/schemas/candidateSchema.ts" << 'TSEOF'
import { z } from 'zod';

export const candidateSchema = z.object({
  // TODO: define validation rules
});
TSEOF

mkdir -p "$SRC_ROOT/shared/schemas"
cat > "$SRC_ROOT/shared/schemas/cvSchema.ts" << 'TSEOF'
import { z } from 'zod';

export const cvSchema = z.object({
  // TODO: define validation rules
});
TSEOF

mkdir -p "$SRC_ROOT/shared/schemas"
cat > "$SRC_ROOT/shared/schemas/jobSchema.ts" << 'TSEOF'
import { z } from 'zod';

export const jobSchema = z.object({
  // TODO: define validation rules
});
TSEOF

mkdir -p "$SRC_ROOT/shared/schemas"
cat > "$SRC_ROOT/shared/schemas/applicationSchema.ts" << 'TSEOF'
import { z } from 'zod';

export const applicationSchema = z.object({
  // TODO: define validation rules
});
TSEOF

mkdir -p "$SRC_ROOT/shared/schemas"
cat > "$SRC_ROOT/shared/schemas/companySchema.ts" << 'TSEOF'
import { z } from 'zod';

export const companySchema = z.object({
  // TODO: define validation rules
});
TSEOF

mkdir -p "$SRC_ROOT/shared/schemas"
cat > "$SRC_ROOT/shared/schemas/interviewSchema.ts" << 'TSEOF'
import { z } from 'zod';

export const interviewSchema = z.object({
  // TODO: define validation rules
});
TSEOF

mkdir -p "$SRC_ROOT/shared/schemas"
cat > "$SRC_ROOT/shared/schemas/messageSchema.ts" << 'TSEOF'
import { z } from 'zod';

export const messageSchema = z.object({
  // TODO: define validation rules
});
TSEOF

mkdir -p "$SRC_ROOT/shared/constants"
cat > "$SRC_ROOT/shared/constants/routes.ts" << 'TSEOF'
// TODO: define routes constants
export const ROUTES = {};
TSEOF

mkdir -p "$SRC_ROOT/shared/constants"
cat > "$SRC_ROOT/shared/constants/queryKeys.ts" << 'TSEOF'
// TODO: define queryKeys constants
export const QUERYKEYS = {};
TSEOF

mkdir -p "$SRC_ROOT/shared/constants"
cat > "$SRC_ROOT/shared/constants/roles.ts" << 'TSEOF'
// TODO: define roles constants
export const ROLES = {};
TSEOF

mkdir -p "$SRC_ROOT/shared/constants"
cat > "$SRC_ROOT/shared/constants/status.ts" << 'TSEOF'
// TODO: define status constants
export const STATUS = {};
TSEOF

mkdir -p "$SRC_ROOT/shared/api"
cat > "$SRC_ROOT/shared/api/axiosClient.ts" << 'TSEOF'
// TODO: implement axiosClient
export {};
TSEOF

mkdir -p "$SRC_ROOT/shared/api"
cat > "$SRC_ROOT/shared/api/endpoints.ts" << 'TSEOF'
// TODO: implement endpoints
export {};
TSEOF

mkdir -p "$SRC_ROOT/features/auth/pages"
cat > "$SRC_ROOT/features/auth/pages/LoginPage.tsx" << 'TSEOF'
export default function LoginPage() {
  return (
    <div>
      {/* TODO: implement LoginPage */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/auth/pages"
cat > "$SRC_ROOT/features/auth/pages/RegisterPage.tsx" << 'TSEOF'
export default function RegisterPage() {
  return (
    <div>
      {/* TODO: implement RegisterPage */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/auth/pages"
cat > "$SRC_ROOT/features/auth/pages/ForgotPasswordPage.tsx" << 'TSEOF'
export default function ForgotPasswordPage() {
  return (
    <div>
      {/* TODO: implement ForgotPasswordPage */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/auth/pages"
cat > "$SRC_ROOT/features/auth/pages/ResetPasswordPage.tsx" << 'TSEOF'
export default function ResetPasswordPage() {
  return (
    <div>
      {/* TODO: implement ResetPasswordPage */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/auth/pages"
cat > "$SRC_ROOT/features/auth/pages/VerifyOtpPage.tsx" << 'TSEOF'
export default function VerifyOtpPage() {
  return (
    <div>
      {/* TODO: implement VerifyOtpPage */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/auth/pages"
cat > "$SRC_ROOT/features/auth/pages/WelcomePage.tsx" << 'TSEOF'
export default function WelcomePage() {
  return (
    <div>
      {/* TODO: implement WelcomePage */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/auth/components"
cat > "$SRC_ROOT/features/auth/components/LoginForm.tsx" << 'TSEOF'
export default function LoginForm() {
  return (
    <div>
      {/* TODO: implement LoginForm */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/auth/components"
cat > "$SRC_ROOT/features/auth/components/RegisterForm.tsx" << 'TSEOF'
export default function RegisterForm() {
  return (
    <div>
      {/* TODO: implement RegisterForm */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/auth"
cat > "$SRC_ROOT/features/auth/authService.ts" << 'TSEOF'
// TODO: goi API qua axiosClient (xem shared/api/axiosClient.ts)
export const authService = {
  // TODO: cac ham CRUD lien quan
};
TSEOF

mkdir -p "$SRC_ROOT/features/auth"
cat > "$SRC_ROOT/features/auth/authSlice.ts" << 'TSEOF'
import { createSlice } from '@reduxjs/toolkit';

interface AuthState {
  // TODO: define state shape
}

const initialState: AuthState = {};

const authSlice = createSlice({
  name: 'auth',
  initialState,
  reducers: {
    // TODO: define reducers
  },
});

export default authSlice.reducer;
TSEOF

mkdir -p "$SRC_ROOT/features/candidate/pages"
cat > "$SRC_ROOT/features/candidate/pages/CandidateProfilePage.tsx" << 'TSEOF'
export default function CandidateProfilePage() {
  return (
    <div>
      {/* TODO: implement CandidateProfilePage */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/candidate/components"
cat > "$SRC_ROOT/features/candidate/components/CandidateProfileForm.tsx" << 'TSEOF'
export default function CandidateProfileForm() {
  return (
    <div>
      {/* TODO: implement CandidateProfileForm */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/candidate"
cat > "$SRC_ROOT/features/candidate/candidateService.ts" << 'TSEOF'
// TODO: goi API qua axiosClient (xem shared/api/axiosClient.ts)
export const candidateService = {
  // TODO: cac ham CRUD lien quan
};
TSEOF

mkdir -p "$SRC_ROOT/features/candidate"
cat > "$SRC_ROOT/features/candidate/candidateSlice.ts" << 'TSEOF'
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
TSEOF

mkdir -p "$SRC_ROOT/features/cv/pages"
cat > "$SRC_ROOT/features/cv/pages/CVListPage.tsx" << 'TSEOF'
export default function CVListPage() {
  return (
    <div>
      {/* TODO: implement CVListPage */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/cv/pages"
cat > "$SRC_ROOT/features/cv/pages/CVEditorPage.tsx" << 'TSEOF'
export default function CVEditorPage() {
  return (
    <div>
      {/* TODO: implement CVEditorPage */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/cv/pages"
cat > "$SRC_ROOT/features/cv/pages/CVPreviewPage.tsx" << 'TSEOF'
export default function CVPreviewPage() {
  return (
    <div>
      {/* TODO: implement CVPreviewPage */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/cv/pages"
cat > "$SRC_ROOT/features/cv/pages/CVPublicPage.tsx" << 'TSEOF'
export default function CVPublicPage() {
  return (
    <div>
      {/* TODO: implement CVPublicPage */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/cv/components"
cat > "$SRC_ROOT/features/cv/components/CVCard.tsx" << 'TSEOF'
export default function CVCard() {
  return (
    <div>
      {/* TODO: implement CVCard */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/cv/components"
cat > "$SRC_ROOT/features/cv/components/CVTemplateSelector.tsx" << 'TSEOF'
export default function CVTemplateSelector() {
  return (
    <div>
      {/* TODO: implement CVTemplateSelector */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/cv/components"
cat > "$SRC_ROOT/features/cv/components/CVScoreCard.tsx" << 'TSEOF'
export default function CVScoreCard() {
  return (
    <div>
      {/* TODO: implement CVScoreCard */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/cv/components"
cat > "$SRC_ROOT/features/cv/components/AIAssistPanel.tsx" << 'TSEOF'
export default function AIAssistPanel() {
  return (
    <div>
      {/* TODO: implement AIAssistPanel */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/cv/components"
cat > "$SRC_ROOT/features/cv/components/CVImportModal.tsx" << 'TSEOF'
export default function CVImportModal() {
  return (
    <div>
      {/* TODO: implement CVImportModal */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/cv/components"
cat > "$SRC_ROOT/features/cv/components/CVExportMenu.tsx" << 'TSEOF'
export default function CVExportMenu() {
  return (
    <div>
      {/* TODO: implement CVExportMenu */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/cv/components/CVEditor"
cat > "$SRC_ROOT/features/cv/components/CVEditor/index.tsx" << 'TSEOF'
export default function index() {
  return (
    <div>
      {/* TODO: implement index */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/cv/components/CVEditor"
cat > "$SRC_ROOT/features/cv/components/CVEditor/EducationForm.tsx" << 'TSEOF'
export default function EducationForm() {
  return (
    <div>
      {/* TODO: implement EducationForm */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/cv/components/CVEditor"
cat > "$SRC_ROOT/features/cv/components/CVEditor/ExperienceForm.tsx" << 'TSEOF'
export default function ExperienceForm() {
  return (
    <div>
      {/* TODO: implement ExperienceForm */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/cv/components/CVEditor"
cat > "$SRC_ROOT/features/cv/components/CVEditor/SkillForm.tsx" << 'TSEOF'
export default function SkillForm() {
  return (
    <div>
      {/* TODO: implement SkillForm */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/cv/components/CVEditor"
cat > "$SRC_ROOT/features/cv/components/CVEditor/CertificateForm.tsx" << 'TSEOF'
export default function CertificateForm() {
  return (
    <div>
      {/* TODO: implement CertificateForm */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/cv/components/CVEditor"
cat > "$SRC_ROOT/features/cv/components/CVEditor/ProjectForm.tsx" << 'TSEOF'
export default function ProjectForm() {
  return (
    <div>
      {/* TODO: implement ProjectForm */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/cv/components/CVEditor"
cat > "$SRC_ROOT/features/cv/components/CVEditor/LanguageForm.tsx" << 'TSEOF'
export default function LanguageForm() {
  return (
    <div>
      {/* TODO: implement LanguageForm */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/cv"
cat > "$SRC_ROOT/features/cv/cvService.ts" << 'TSEOF'
// TODO: goi API qua axiosClient (xem shared/api/axiosClient.ts)
export const cvService = {
  // TODO: cac ham CRUD lien quan
};
TSEOF

mkdir -p "$SRC_ROOT/features/cv"
cat > "$SRC_ROOT/features/cv/educationService.ts" << 'TSEOF'
// TODO: goi API qua axiosClient (xem shared/api/axiosClient.ts)
export const educationService = {
  // TODO: cac ham CRUD lien quan
};
TSEOF

mkdir -p "$SRC_ROOT/features/cv"
cat > "$SRC_ROOT/features/cv/experienceService.ts" << 'TSEOF'
// TODO: goi API qua axiosClient (xem shared/api/axiosClient.ts)
export const experienceService = {
  // TODO: cac ham CRUD lien quan
};
TSEOF

mkdir -p "$SRC_ROOT/features/cv"
cat > "$SRC_ROOT/features/cv/cvSkillService.ts" << 'TSEOF'
// TODO: goi API qua axiosClient (xem shared/api/axiosClient.ts)
export const cvSkillService = {
  // TODO: cac ham CRUD lien quan
};
TSEOF

mkdir -p "$SRC_ROOT/features/cv"
cat > "$SRC_ROOT/features/cv/certificateService.ts" << 'TSEOF'
// TODO: goi API qua axiosClient (xem shared/api/axiosClient.ts)
export const certificateService = {
  // TODO: cac ham CRUD lien quan
};
TSEOF

mkdir -p "$SRC_ROOT/features/cv"
cat > "$SRC_ROOT/features/cv/projectService.ts" << 'TSEOF'
// TODO: goi API qua axiosClient (xem shared/api/axiosClient.ts)
export const projectService = {
  // TODO: cac ham CRUD lien quan
};
TSEOF

mkdir -p "$SRC_ROOT/features/cv"
cat > "$SRC_ROOT/features/cv/cvLanguageService.ts" << 'TSEOF'
// TODO: goi API qua axiosClient (xem shared/api/axiosClient.ts)
export const cvLanguageService = {
  // TODO: cac ham CRUD lien quan
};
TSEOF

mkdir -p "$SRC_ROOT/features/cv"
cat > "$SRC_ROOT/features/cv/cvSlice.ts" << 'TSEOF'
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
TSEOF

mkdir -p "$SRC_ROOT/features/job/pages"
cat > "$SRC_ROOT/features/job/pages/JobListPage.tsx" << 'TSEOF'
export default function JobListPage() {
  return (
    <div>
      {/* TODO: implement JobListPage */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/job/pages"
cat > "$SRC_ROOT/features/job/pages/JobDetailPage.tsx" << 'TSEOF'
export default function JobDetailPage() {
  return (
    <div>
      {/* TODO: implement JobDetailPage */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/job/pages"
cat > "$SRC_ROOT/features/job/pages/SavedJobsPage.tsx" << 'TSEOF'
export default function SavedJobsPage() {
  return (
    <div>
      {/* TODO: implement SavedJobsPage */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/job/components"
cat > "$SRC_ROOT/features/job/components/JobCard.tsx" << 'TSEOF'
export default function JobCard() {
  return (
    <div>
      {/* TODO: implement JobCard */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/job/components"
cat > "$SRC_ROOT/features/job/components/JobFilter.tsx" << 'TSEOF'
export default function JobFilter() {
  return (
    <div>
      {/* TODO: implement JobFilter */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/job/components"
cat > "$SRC_ROOT/features/job/components/JobSearchBar.tsx" << 'TSEOF'
export default function JobSearchBar() {
  return (
    <div>
      {/* TODO: implement JobSearchBar */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/job/components"
cat > "$SRC_ROOT/features/job/components/JobBadge.tsx" << 'TSEOF'
export default function JobBadge() {
  return (
    <div>
      {/* TODO: implement JobBadge */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/job/components"
cat > "$SRC_ROOT/features/job/components/SalaryRange.tsx" << 'TSEOF'
export default function SalaryRange() {
  return (
    <div>
      {/* TODO: implement SalaryRange */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/job/components"
cat > "$SRC_ROOT/features/job/components/AIJobRecommend.tsx" << 'TSEOF'
export default function AIJobRecommend() {
  return (
    <div>
      {/* TODO: implement AIJobRecommend */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/job"
cat > "$SRC_ROOT/features/job/jobService.ts" << 'TSEOF'
// TODO: goi API qua axiosClient (xem shared/api/axiosClient.ts)
export const jobService = {
  // TODO: cac ham CRUD lien quan
};
TSEOF

mkdir -p "$SRC_ROOT/features/job"
cat > "$SRC_ROOT/features/job/jobSlice.ts" << 'TSEOF'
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
TSEOF

mkdir -p "$SRC_ROOT/features/application/pages"
cat > "$SRC_ROOT/features/application/pages/MyApplicationsPage.tsx" << 'TSEOF'
export default function MyApplicationsPage() {
  return (
    <div>
      {/* TODO: implement MyApplicationsPage */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/application/pages"
cat > "$SRC_ROOT/features/application/pages/ApplicationDetailPage.tsx" << 'TSEOF'
export default function ApplicationDetailPage() {
  return (
    <div>
      {/* TODO: implement ApplicationDetailPage */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/application/components"
cat > "$SRC_ROOT/features/application/components/ApplicationCard.tsx" << 'TSEOF'
export default function ApplicationCard() {
  return (
    <div>
      {/* TODO: implement ApplicationCard */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/application/components"
cat > "$SRC_ROOT/features/application/components/ApplyModal.tsx" << 'TSEOF'
export default function ApplyModal() {
  return (
    <div>
      {/* TODO: implement ApplyModal */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/application/components"
cat > "$SRC_ROOT/features/application/components/StatusBadge.tsx" << 'TSEOF'
export default function StatusBadge() {
  return (
    <div>
      {/* TODO: implement StatusBadge */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/application/components"
cat > "$SRC_ROOT/features/application/components/ApplicationTimeline.tsx" << 'TSEOF'
export default function ApplicationTimeline() {
  return (
    <div>
      {/* TODO: implement ApplicationTimeline */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/application"
cat > "$SRC_ROOT/features/application/applicationService.ts" << 'TSEOF'
// TODO: goi API qua axiosClient (xem shared/api/axiosClient.ts)
export const applicationService = {
  // TODO: cac ham CRUD lien quan
};
TSEOF

mkdir -p "$SRC_ROOT/features/application"
cat > "$SRC_ROOT/features/application/applicationSlice.ts" << 'TSEOF'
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
TSEOF

mkdir -p "$SRC_ROOT/features/company/pages"
cat > "$SRC_ROOT/features/company/pages/CompanyListPage.tsx" << 'TSEOF'
export default function CompanyListPage() {
  return (
    <div>
      {/* TODO: implement CompanyListPage */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/company/pages"
cat > "$SRC_ROOT/features/company/pages/CompanyPublicPage.tsx" << 'TSEOF'
export default function CompanyPublicPage() {
  return (
    <div>
      {/* TODO: implement CompanyPublicPage */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/company/pages"
cat > "$SRC_ROOT/features/company/pages/CompanyProfilePage.tsx" << 'TSEOF'
export default function CompanyProfilePage() {
  return (
    <div>
      {/* TODO: implement CompanyProfilePage */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/company/components"
cat > "$SRC_ROOT/features/company/components/CompanyCard.tsx" << 'TSEOF'
export default function CompanyCard() {
  return (
    <div>
      {/* TODO: implement CompanyCard */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/company/components"
cat > "$SRC_ROOT/features/company/components/CompanyProfileForm.tsx" << 'TSEOF'
export default function CompanyProfileForm() {
  return (
    <div>
      {/* TODO: implement CompanyProfileForm */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/company/components"
cat > "$SRC_ROOT/features/company/components/CompanyImageGallery.tsx" << 'TSEOF'
export default function CompanyImageGallery() {
  return (
    <div>
      {/* TODO: implement CompanyImageGallery */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/company/components"
cat > "$SRC_ROOT/features/company/components/CompanyBenefitEditor.tsx" << 'TSEOF'
export default function CompanyBenefitEditor() {
  return (
    <div>
      {/* TODO: implement CompanyBenefitEditor */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/company"
cat > "$SRC_ROOT/features/company/companyService.ts" << 'TSEOF'
// TODO: goi API qua axiosClient (xem shared/api/axiosClient.ts)
export const companyService = {
  // TODO: cac ham CRUD lien quan
};
TSEOF

mkdir -p "$SRC_ROOT/features/company"
cat > "$SRC_ROOT/features/company/companySlice.ts" << 'TSEOF'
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
TSEOF

mkdir -p "$SRC_ROOT/features/candidatepool/pages"
cat > "$SRC_ROOT/features/candidatepool/pages/SavedCandidatesPage.tsx" << 'TSEOF'
export default function SavedCandidatesPage() {
  return (
    <div>
      {/* TODO: implement SavedCandidatesPage */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/candidatepool/components"
cat > "$SRC_ROOT/features/candidatepool/components/SaveCandidateButton.tsx" << 'TSEOF'
export default function SaveCandidateButton() {
  return (
    <div>
      {/* TODO: implement SaveCandidateButton */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/candidatepool/components"
cat > "$SRC_ROOT/features/candidatepool/components/CandidateReviewModal.tsx" << 'TSEOF'
export default function CandidateReviewModal() {
  return (
    <div>
      {/* TODO: implement CandidateReviewModal */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/candidatepool"
cat > "$SRC_ROOT/features/candidatepool/candidatePoolService.ts" << 'TSEOF'
// TODO: goi API qua axiosClient (xem shared/api/axiosClient.ts)
export const candidatePoolService = {
  // TODO: cac ham CRUD lien quan
};
TSEOF

mkdir -p "$SRC_ROOT/features/candidatepool"
cat > "$SRC_ROOT/features/candidatepool/candidatePoolSlice.ts" << 'TSEOF'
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
TSEOF

mkdir -p "$SRC_ROOT/features/messaging/pages"
cat > "$SRC_ROOT/features/messaging/pages/MessagesPage.tsx" << 'TSEOF'
export default function MessagesPage() {
  return (
    <div>
      {/* TODO: implement MessagesPage */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/messaging/components"
cat > "$SRC_ROOT/features/messaging/components/ConversationList.tsx" << 'TSEOF'
export default function ConversationList() {
  return (
    <div>
      {/* TODO: implement ConversationList */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/messaging/components"
cat > "$SRC_ROOT/features/messaging/components/ConversationItem.tsx" << 'TSEOF'
export default function ConversationItem() {
  return (
    <div>
      {/* TODO: implement ConversationItem */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/messaging/components"
cat > "$SRC_ROOT/features/messaging/components/ChatWindow.tsx" << 'TSEOF'
export default function ChatWindow() {
  return (
    <div>
      {/* TODO: implement ChatWindow */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/messaging/components"
cat > "$SRC_ROOT/features/messaging/components/MessageBubble.tsx" << 'TSEOF'
export default function MessageBubble() {
  return (
    <div>
      {/* TODO: implement MessageBubble */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/messaging/components"
cat > "$SRC_ROOT/features/messaging/components/MessageInput.tsx" << 'TSEOF'
export default function MessageInput() {
  return (
    <div>
      {/* TODO: implement MessageInput */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/messaging"
cat > "$SRC_ROOT/features/messaging/messagingService.ts" << 'TSEOF'
// TODO: goi API qua axiosClient (xem shared/api/axiosClient.ts)
export const messagingService = {
  // TODO: cac ham CRUD lien quan
};
TSEOF

mkdir -p "$SRC_ROOT/features/messaging"
cat > "$SRC_ROOT/features/messaging/messagingSlice.ts" << 'TSEOF'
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
TSEOF

mkdir -p "$SRC_ROOT/features/employer/pages"
cat > "$SRC_ROOT/features/employer/pages/DashboardPage.tsx" << 'TSEOF'
export default function DashboardPage() {
  return (
    <div>
      {/* TODO: implement DashboardPage */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/employer/pages"
cat > "$SRC_ROOT/features/employer/pages/JobManagePage.tsx" << 'TSEOF'
export default function JobManagePage() {
  return (
    <div>
      {/* TODO: implement JobManagePage */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/employer/pages"
cat > "$SRC_ROOT/features/employer/pages/JobCreatePage.tsx" << 'TSEOF'
export default function JobCreatePage() {
  return (
    <div>
      {/* TODO: implement JobCreatePage */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/employer/pages"
cat > "$SRC_ROOT/features/employer/pages/JobEditPage.tsx" << 'TSEOF'
export default function JobEditPage() {
  return (
    <div>
      {/* TODO: implement JobEditPage */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/employer/pages"
cat > "$SRC_ROOT/features/employer/pages/CandidateManagePage.tsx" << 'TSEOF'
export default function CandidateManagePage() {
  return (
    <div>
      {/* TODO: implement CandidateManagePage */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/employer/pages"
cat > "$SRC_ROOT/features/employer/pages/CandidateDetailPage.tsx" << 'TSEOF'
export default function CandidateDetailPage() {
  return (
    <div>
      {/* TODO: implement CandidateDetailPage */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/employer/pages"
cat > "$SRC_ROOT/features/employer/pages/InterviewPage.tsx" << 'TSEOF'
export default function InterviewPage() {
  return (
    <div>
      {/* TODO: implement InterviewPage */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/employer/pages"
cat > "$SRC_ROOT/features/employer/pages/OnboardingPage.tsx" << 'TSEOF'
export default function OnboardingPage() {
  return (
    <div>
      {/* TODO: implement OnboardingPage */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/employer/pages"
cat > "$SRC_ROOT/features/employer/pages/SettingsPage.tsx" << 'TSEOF'
export default function SettingsPage() {
  return (
    <div>
      {/* TODO: implement SettingsPage */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/employer/pages"
cat > "$SRC_ROOT/features/employer/pages/ReportsPage.tsx" << 'TSEOF'
export default function ReportsPage() {
  return (
    <div>
      {/* TODO: implement ReportsPage */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/employer/components"
cat > "$SRC_ROOT/features/employer/components/CandidateCard.tsx" << 'TSEOF'
export default function CandidateCard() {
  return (
    <div>
      {/* TODO: implement CandidateCard */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/employer/components"
cat > "$SRC_ROOT/features/employer/components/CandidateKanban.tsx" << 'TSEOF'
export default function CandidateKanban() {
  return (
    <div>
      {/* TODO: implement CandidateKanban */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/employer/components"
cat > "$SRC_ROOT/features/employer/components/InterviewModal.tsx" << 'TSEOF'
export default function InterviewModal() {
  return (
    <div>
      {/* TODO: implement InterviewModal */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/employer/components"
cat > "$SRC_ROOT/features/employer/components/JobStatsCard.tsx" << 'TSEOF'
export default function JobStatsCard() {
  return (
    <div>
      {/* TODO: implement JobStatsCard */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/employer/components"
cat > "$SRC_ROOT/features/employer/components/SubscriptionGate.tsx" << 'TSEOF'
export default function SubscriptionGate() {
  return (
    <div>
      {/* TODO: implement SubscriptionGate */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/employer"
cat > "$SRC_ROOT/features/employer/employerService.ts" << 'TSEOF'
// TODO: goi API qua axiosClient (xem shared/api/axiosClient.ts)
export const employerService = {
  // TODO: cac ham CRUD lien quan
};
TSEOF

mkdir -p "$SRC_ROOT/features/employer"
cat > "$SRC_ROOT/features/employer/employerSlice.ts" << 'TSEOF'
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
TSEOF

mkdir -p "$SRC_ROOT/features/payment/pages"
cat > "$SRC_ROOT/features/payment/pages/PricingPage.tsx" << 'TSEOF'
export default function PricingPage() {
  return (
    <div>
      {/* TODO: implement PricingPage */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/payment/pages"
cat > "$SRC_ROOT/features/payment/pages/CheckoutPage.tsx" << 'TSEOF'
export default function CheckoutPage() {
  return (
    <div>
      {/* TODO: implement CheckoutPage */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/payment/pages"
cat > "$SRC_ROOT/features/payment/pages/SubscriptionPage.tsx" << 'TSEOF'
export default function SubscriptionPage() {
  return (
    <div>
      {/* TODO: implement SubscriptionPage */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/payment/pages"
cat > "$SRC_ROOT/features/payment/pages/InvoicePage.tsx" << 'TSEOF'
export default function InvoicePage() {
  return (
    <div>
      {/* TODO: implement InvoicePage */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/payment/components"
cat > "$SRC_ROOT/features/payment/components/PlanCard.tsx" << 'TSEOF'
export default function PlanCard() {
  return (
    <div>
      {/* TODO: implement PlanCard */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/payment/components"
cat > "$SRC_ROOT/features/payment/components/PaymentForm.tsx" << 'TSEOF'
export default function PaymentForm() {
  return (
    <div>
      {/* TODO: implement PaymentForm */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/payment"
cat > "$SRC_ROOT/features/payment/paymentService.ts" << 'TSEOF'
// TODO: goi API qua axiosClient (xem shared/api/axiosClient.ts)
export const paymentService = {
  // TODO: cac ham CRUD lien quan
};
TSEOF

mkdir -p "$SRC_ROOT/features/payment"
cat > "$SRC_ROOT/features/payment/paymentSlice.ts" << 'TSEOF'
import { createSlice } from '@reduxjs/toolkit';

interface PaymentState {
  // TODO: define state shape
}

const initialState: PaymentState = {};

const paymentSlice = createSlice({
  name: 'payment',
  initialState,
  reducers: {
    // TODO: define reducers
  },
});

export default paymentSlice.reducer;
TSEOF

mkdir -p "$SRC_ROOT/features/admin/pages"
cat > "$SRC_ROOT/features/admin/pages/DashboardPage.tsx" << 'TSEOF'
export default function DashboardPage() {
  return (
    <div>
      {/* TODO: implement DashboardPage */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/admin/pages"
cat > "$SRC_ROOT/features/admin/pages/UserManagePage.tsx" << 'TSEOF'
export default function UserManagePage() {
  return (
    <div>
      {/* TODO: implement UserManagePage */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/admin/pages"
cat > "$SRC_ROOT/features/admin/pages/ReportPage.tsx" << 'TSEOF'
export default function ReportPage() {
  return (
    <div>
      {/* TODO: implement ReportPage */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/admin/pages"
cat > "$SRC_ROOT/features/admin/pages/ModerationPage.tsx" << 'TSEOF'
export default function ModerationPage() {
  return (
    <div>
      {/* TODO: implement ModerationPage */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/admin/pages"
cat > "$SRC_ROOT/features/admin/pages/AuditLogPage.tsx" << 'TSEOF'
export default function AuditLogPage() {
  return (
    <div>
      {/* TODO: implement AuditLogPage */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/admin/components"
cat > "$SRC_ROOT/features/admin/components/StatsOverview.tsx" << 'TSEOF'
export default function StatsOverview() {
  return (
    <div>
      {/* TODO: implement StatsOverview */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/admin/components"
cat > "$SRC_ROOT/features/admin/components/UserTable.tsx" << 'TSEOF'
export default function UserTable() {
  return (
    <div>
      {/* TODO: implement UserTable */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/admin/components"
cat > "$SRC_ROOT/features/admin/components/UserActionMenu.tsx" << 'TSEOF'
export default function UserActionMenu() {
  return (
    <div>
      {/* TODO: implement UserActionMenu */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/admin/components"
cat > "$SRC_ROOT/features/admin/components/RevenueChart.tsx" << 'TSEOF'
export default function RevenueChart() {
  return (
    <div>
      {/* TODO: implement RevenueChart */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/admin/components"
cat > "$SRC_ROOT/features/admin/components/ModerationQueue.tsx" << 'TSEOF'
export default function ModerationQueue() {
  return (
    <div>
      {/* TODO: implement ModerationQueue */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/admin"
cat > "$SRC_ROOT/features/admin/adminService.ts" << 'TSEOF'
// TODO: goi API qua axiosClient (xem shared/api/axiosClient.ts)
export const adminService = {
  // TODO: cac ham CRUD lien quan
};
TSEOF

mkdir -p "$SRC_ROOT/features/admin"
cat > "$SRC_ROOT/features/admin/adminSlice.ts" << 'TSEOF'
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
TSEOF

mkdir -p "$SRC_ROOT/features/notification/components"
cat > "$SRC_ROOT/features/notification/components/NotificationBell.tsx" << 'TSEOF'
export default function NotificationBell() {
  return (
    <div>
      {/* TODO: implement NotificationBell */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/notification/components"
cat > "$SRC_ROOT/features/notification/components/NotificationList.tsx" << 'TSEOF'
export default function NotificationList() {
  return (
    <div>
      {/* TODO: implement NotificationList */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/notification"
cat > "$SRC_ROOT/features/notification/notificationService.ts" << 'TSEOF'
// TODO: goi API qua axiosClient (xem shared/api/axiosClient.ts)
export const notificationService = {
  // TODO: cac ham CRUD lien quan
};
TSEOF

mkdir -p "$SRC_ROOT/features/notification"
cat > "$SRC_ROOT/features/notification/notificationSlice.ts" << 'TSEOF'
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
TSEOF

mkdir -p "$SRC_ROOT/features/content/pages"
cat > "$SRC_ROOT/features/content/pages/CareerGuideListPage.tsx" << 'TSEOF'
export default function CareerGuideListPage() {
  return (
    <div>
      {/* TODO: implement CareerGuideListPage */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/content/pages"
cat > "$SRC_ROOT/features/content/pages/CareerGuideDetailPage.tsx" << 'TSEOF'
export default function CareerGuideDetailPage() {
  return (
    <div>
      {/* TODO: implement CareerGuideDetailPage */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/features/content/pages"
cat > "$SRC_ROOT/features/content/pages/ToolsPage.tsx" << 'TSEOF'
export default function ToolsPage() {
  return (
    <div>
      {/* TODO: implement ToolsPage */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/layouts"
cat > "$SRC_ROOT/layouts/MainLayout.tsx" << 'TSEOF'
export default function MainLayout() {
  return (
    <div>
      {/* TODO: implement MainLayout */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/layouts"
cat > "$SRC_ROOT/layouts/EmployerLayout.tsx" << 'TSEOF'
export default function EmployerLayout() {
  return (
    <div>
      {/* TODO: implement EmployerLayout */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/layouts"
cat > "$SRC_ROOT/layouts/AdminLayout.tsx" << 'TSEOF'
export default function AdminLayout() {
  return (
    <div>
      {/* TODO: implement AdminLayout */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/layouts"
cat > "$SRC_ROOT/layouts/AuthLayout.tsx" << 'TSEOF'
export default function AuthLayout() {
  return (
    <div>
      {/* TODO: implement AuthLayout */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/layouts/guards"
cat > "$SRC_ROOT/layouts/guards/PrivateRoute.tsx" << 'TSEOF'
export default function PrivateRoute() {
  return (
    <div>
      {/* TODO: implement PrivateRoute */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/layouts/guards"
cat > "$SRC_ROOT/layouts/guards/RoleRoute.tsx" << 'TSEOF'
export default function RoleRoute() {
  return (
    <div>
      {/* TODO: implement RoleRoute */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/layouts/guards"
cat > "$SRC_ROOT/layouts/guards/GuestRoute.tsx" << 'TSEOF'
export default function GuestRoute() {
  return (
    <div>
      {/* TODO: implement GuestRoute */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/pages"
cat > "$SRC_ROOT/pages/HomePage.tsx" << 'TSEOF'
export default function HomePage() {
  return (
    <div>
      {/* TODO: implement HomePage */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/pages"
cat > "$SRC_ROOT/pages/NotFoundPage.tsx" << 'TSEOF'
export default function NotFoundPage() {
  return (
    <div>
      {/* TODO: implement NotFoundPage */}
    </div>
  );
}
TSEOF

mkdir -p "$SRC_ROOT/pages"
cat > "$SRC_ROOT/pages/ForbiddenPage.tsx" << 'TSEOF'
export default function ForbiddenPage() {
  return (
    <div>
      {/* TODO: implement ForbiddenPage */}
    </div>
  );
}
TSEOF

echo "Da tao xong 184 file."
echo "Kiem tra: find $SRC_ROOT -type f \( -name \"*.ts\" -o -name \"*.tsx\" \) | wc -l"