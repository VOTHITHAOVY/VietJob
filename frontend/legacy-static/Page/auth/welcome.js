/* ================================================================
   welcome.js — Employer Hub (trang giới thiệu nhà tuyển dụng)
   Xử lý: highlight tab đang xem trong dải mục lục hồ sơ (tab-rail)
   khi cuộn trang, dựa trên section đang ở giữa màn hình.
   ================================================================ */

document.addEventListener('DOMContentLoaded', () => {
  const tabs = Array.from(document.querySelectorAll('.tab-item'));
  const sections = tabs
    .map(tab => document.getElementById(tab.dataset.target))
    .filter(Boolean);

  if (!tabs.length || !sections.length) return;

  function setActiveTab(id) {
    tabs.forEach(tab => {
      tab.classList.toggle('active', tab.dataset.target === id);
    });
  }

  const observer = new IntersectionObserver((entries) => {
    entries.forEach(entry => {
      if (entry.isIntersecting) {
        setActiveTab(entry.target.id);
      }
    });
  }, {
    root: null,
    rootMargin: '-40% 0px -50% 0px', // kích hoạt khi section ở khoảng giữa màn hình
    threshold: 0
  });

  sections.forEach(section => observer.observe(section));

  // Đưa tab đang active vào tầm nhìn khi cuộn ngang trên mobile
  tabs.forEach(tab => {
    tab.addEventListener('click', () => {
      setTimeout(() => {
        tab.scrollIntoView({ behavior: 'smooth', inline: 'center', block: 'nearest' });
      }, 300);
    });
  });
});