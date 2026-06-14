# مرجع APIs - تطبيق نعمة

هذا المستند يحتوي على جميع الـ APIs المتاحة في الباك اند (من ملف Postman Collection).

## Base URL
```
{{BaseUrl}}/Api
```

---

## 1. Account APIs (المصادقة) ✅ مربوط

### 1.1 SignUp (إنشاء حساب)
- **Method**: POST
- **Endpoint**: `/Api/Account/SignUp`
- **Body**:
```json
{
  "name": "string",
  "email": "string",
  "password": "string"
}
```

### 1.2 SignIn (تسجيل الدخول)
- **Method**: POST
- **Endpoint**: `/Api/Account/SignIn`
- **Body**:
```json
{
  "email": "string",
  "password": "string"
}
```
- **Response**:
```json
{
  "name": "string",
  "email": "string",
  "token": "string"
}
```

### 1.3 ConfirmEmail (تأكيد البريد)
- **Method**: POST
- **Endpoint**: `/Api/Account/ConfirmEmail`
- **Body**:
```json
{
  "email": "string",
  "otp": "string"
}
```
- **Response**: نفس response الـ SignIn

### 1.4 ResendEmail (إعادة إرسال OTP)
- **Method**: POST
- **Endpoint**: `/Api/Account/ResendEmail`
- **Body**:
```json
{
  "email": "string"
}
```

### 1.5 ForgetPassword (نسيت كلمة المرور)
- **Method**: POST
- **Endpoint**: `/Api/Account/ForgetPassword`
- **Body**:
```json
{
  "email": "string"
}
```

### 1.6 ResetPassword (إعادة تعيين كلمة المرور)
- **Method**: POST
- **Endpoint**: `/Api/Account/ResetPasword`
- **Body**:
```json
{
  "email": "string",
  "otp": "string",
  "newPassword": "string",
  "confirmNewPassword": "string"
}
```
- **Response**: نفس response الـ SignIn

---

## 2. Profile APIs (الملف الشخصي)

### 2.1 UserInfo (معلومات المستخدم)
- **Method**: GET
- **Endpoint**: `/Api/Profile/info`
- **Auth**: Bearer Token Required

### 2.2 ImpactStats (إحصائيات التأثير)
- **Method**: GET
- **Endpoint**: `/Api/Profile/impactstats`
- **Auth**: Bearer Token Required

---

## 3. Address APIs (العناوين)

### 3.1 SaveAddress (حفظ عنوان)
- **Method**: POST
- **Endpoint**: `/Api/Addresses`
- **Auth**: Bearer Token Required
- **Body**:
```json
{
  "lable": "string",
  "latitude": 30.0444,
  "longitude": 31.2357,
  "details": "string"
}
```

### 3.2 GetAllAddresses (جلب جميع العناوين)
- **Method**: GET
- **Endpoint**: `/Api/Addresses`
- **Auth**: Bearer Token Required

### 3.3 GetAddressById (جلب عنوان بالـ ID)
- **Method**: GET
- **Endpoint**: `/Api/Addresses/{id}`
- **Auth**: Bearer Token Required

### 3.4 DeleteAddress (حذف عنوان)
- **Method**: DELETE
- **Endpoint**: `/Api/Addresses/{id}`
- **Auth**: Bearer Token Required

---

## 4. UserMarket APIs (سوق المستخدم)

### 4.1 MyProducts (منتجاتي)
- **Method**: GET
- **Endpoint**: `/Api/UserMarket/MyProducts`
- **Query Params**: `?search=string` (optional)
- **Auth**: Bearer Token Required

### 4.2 Get Product By Id
- **Method**: GET
- **Endpoint**: `/Api/UserMarket/MyProducts/{id}`
- **Auth**: Bearer Token Required

### 4.3 GetUserMarket (جلب سوق المستخدمين)
- **Method**: GET
- **Endpoint**: `/Api/UserMarket`
- **Query Params**: 
  - `Search`: string (optional)
  - `PageSize`: number (optional)
  - `PageIndex`: number (optional)
- **Auth**: Bearer Token Required

### 4.4 Add Product (إضافة منتج)
- **Method**: POST
- **Endpoint**: `/Api/UserMarket`
- **Auth**: Bearer Token Required
- **Body**: FormData
  - `Photos`: File[] (multiple)
  - `Name`: string
  - `Discription`: string
  - `Country`: string
  - `City`: string
  - `Phone`: string
  - `WhatsApp`: string
  - `Price`: string

### 4.5 Update Product (تحديث منتج)
- **Method**: PUT
- **Endpoint**: `/Api/UserMarket`
- **Auth**: Bearer Token Required
- **Body**: FormData (نفس Add + Id)

### 4.6 Delete Product (حذف منتج)
- **Method**: DELETE
- **Endpoint**: `/Api/UserMarket/{id}`
- **Auth**: Bearer Token Required

---

## 5. Branch APIs (الفروع)

### 5.1 Get Near Branches (الفروع القريبة)
- **Method**: GET
- **Endpoint**: `/Api/Branch/NearBranches`
- **Query Params**:
  - `MainSectionId`: number (required)
  - `Longitude`: number (required)
  - `Latitude`: number (required)
  - `Sort`: string (optional: "location" or "rate")
  - `Search`: string (optional)
- **Auth**: Bearer Token Required

### 5.2 Get Branch by Id
- **Method**: GET
- **Endpoint**: `/Api/Branch/{id}`
- **Auth**: Bearer Token Required

---

## 6. MainSection APIs (الأقسام الرئيسية)

### 6.1 Get MainSections
- **Method**: GET
- **Endpoint**: `/Api/MainSection`
- **Auth**: Bearer Token Required

---

## 7. Categories APIs (الفئات)

### 7.1 Get Categories for Branch
- **Method**: GET
- **Endpoint**: `/Api/Category/{branchId}`
- **Auth**: Bearer Token Required

---

## 8. Items APIs (المنتجات)

### 8.1 Get Branch Items
- **Method**: GET
- **Endpoint**: `/Api/Item/BranchItems/{branchId}`
- **Query Params**: `?CategoryId=number` (optional)
- **Auth**: Bearer Token Required

### 8.2 Get Item by Id
- **Method**: GET
- **Endpoint**: `/Api/Item/{id}`
- **Auth**: Bearer Token Required

---

## 9. Reviews APIs (التقييمات)

### 9.1 Add Review (إضافة تقييم)
- **Method**: POST
- **Endpoint**: `/Api/Reviews`
- **Auth**: Bearer Token Required
- **Body**: FormData
  - `BranchId`: number
  - `Comment`: string
  - `Rating`: number
  - `Image`: File (optional)

### 9.2 Get Stories (القصص)
- **Method**: GET
- **Endpoint**: `/Api/Reviews/stories`
- **Auth**: Bearer Token Required

### 9.3 Get Branch Reviews
- **Method**: GET
- **Endpoint**: `/Api/Reviews/branch/{branchId}/Reviews`
- **Auth**: Bearer Token Required

---

## 10. Favorite APIs (المفضلة)

### 10.1 Get Favourites
- **Method**: GET
- **Endpoint**: `/Api/Favorite`
- **Query Params**: `?Search=string` (optional)
- **Auth**: Bearer Token Required

### 10.2 Add Favourite
- **Method**: POST
- **Endpoint**: `/Api/Favorite?branchId={id}`
- **Auth**: Bearer Token Required

### 10.3 Remove Favourite
- **Method**: DELETE
- **Endpoint**: `/Api/Favorite?Id={id}`
- **Auth**: Bearer Token Required

---

## 11. Admin Dashboard APIs (لوحة تحكم الأدمن)

### 11.1 Get Applications To Join
- **Method**: GET
- **Endpoint**: `/Api/AdminDashboard/ApplicationsToJoin`
- **Auth**: Admin Token Required

### 11.2 Mark Contacted
- **Method**: PUT
- **Endpoint**: `/Api/AdminDashboard/mark-contacted/{id}`
- **Auth**: Admin Token Required

### 11.3 Main Section Management
- **Add**: POST `/Api/AdminDashboard/mainsection` (FormData: Name, IconURL)
- **Update**: PUT `/Api/AdminDashboard/mainsection` (FormData: Id, Name, IconURL)
- **Delete**: DELETE `/Api/AdminDashboard/mainsection/{id}`
- **Auth**: Admin Token Required

### 11.4 Partner Management
- **Create**: POST `/Api/AdminDashboard/partner`
- **Get All**: GET `/Api/AdminDashboard/partners?search=string`
- **Get By Id**: GET `/Api/AdminDashboard/partner/{id}`
- **Delete**: DELETE `/Api/AdminDashboard/partner/{id}`
- **Settle Account**: PUT `/Api/AdminDashboard/{id}/settle`
- **Auth**: Admin Token Required

### 11.5 Reports
- **Method**: GET
- **Endpoint**: `/Api/AdminDashboard/reports`
- **Query Params**: 
  - `filter`: 0 (day), 1 (month), 2 (year), 3 (all time)
  - `year`: number (optional)
- **Auth**: Admin Token Required

### 11.6 Get All Users
- **Method**: GET
- **Endpoint**: `/Api/AdminDashboard/AllUser`
- **Auth**: Admin Token Required

---

## ملاحظات عامة

### Authentication
- معظم الـ APIs تتطلب Bearer Token في الـ Header
- يتم الحصول على الـ Token من SignIn, ConfirmEmail, أو ResetPassword
- Format: `Authorization: Bearer {token}`

### Error Handling
- 400: بيانات غير صحيحة
- 401: غير مصرح (Token غير صحيح أو منتهي)
- 404: المورد غير موجود
- 500: خطأ في الخادم

### Pagination
بعض الـ APIs تدعم Pagination:
- `PageSize`: عدد العناصر في الصفحة
- `PageIndex`: رقم الصفحة (يبدأ من 1)

### File Upload
عند رفع الملفات، استخدم `multipart/form-data`:
```dart
final formData = FormData.fromMap({
  'Photos': [
    await MultipartFile.fromFile(filePath),
  ],
  'Name': 'Product Name',
  // ... other fields
});
```

---

## الحالة الحالية للتطبيق

✅ **مربوط ومكتمل**: 
- Account APIs (المصادقة)

⏳ **جاهز للربط** (Models و Controllers موجودة):
- Profile APIs
- Address APIs
- UserMarket APIs
- Branch APIs
- Items APIs
- Reviews APIs
- Favorite APIs

📝 **يحتاج إلى ربط**:
- MainSection APIs
- Categories APIs
- Admin Dashboard APIs
