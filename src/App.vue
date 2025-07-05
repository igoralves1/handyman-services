<template>
  <div class="handyman-website">
    <header class="header">
      <div class="container">
        <h1 class="logo">FixIt<span>Pro</span></h1>
        <nav class="nav">
          <a href="#services">Services</a>
          <a href="#about">About</a>
          <a href="#contact">Contact</a>
        </nav>
      </div>
    </header>

    <main>
      <section class="hero">
        <div class="container">
          <div class="hero-content">
            <h2>Quality Home Repairs & Improvements</h2>
            <p>Reliable, professional handyman services for all your household needs</p>
            <a href="#contact" class="btn">Get a Free Estimate</a>
          </div>
        </div>
      </section>

      <section id="services" class="services">
        <div class="container">
          <h2 class="section-title">Our Services</h2>
          <div class="services-grid">
            <div class="service-card" v-for="service in services" :key="service.title">
              <div class="service-icon">
                <i :class="service.icon"></i>
              </div>
              <h3>{{ service.title }}</h3>
              <p>{{ service.description }}</p>
            </div>
          </div>
        </div>
      </section>

      <section id="about" class="about">
        <div class="container">
          <div class="about-content">
            <h2 class="section-title">About FixItPro</h2>
            <p>With over 15 years of experience in home repairs and improvements, FixItPro provides reliable, quality workmanship for all your household needs. We take pride in our attention to detail and commitment to customer satisfaction.</p>
            <div class="features">
              <div class="feature">
                <i class="fas fa-check-circle"></i>
                <span>Licensed & Insured</span>
              </div>
              <div class="feature">
                <i class="fas fa-check-circle"></i>
                <span>Free Estimates</span>
              </div>
              <div class="feature">
                <i class="fas fa-check-circle"></i>
                <span>Same Day Service Available</span>
              </div>
            </div>
          </div>
        </div>
      </section>

      <section id="gallery" class="gallery">
        <div class="container">
          <h2 class="section-title">Our Work</h2>
          <p class="section-subtitle">See the transformation we can bring to your home</p>
          
          <div class="gallery-grid">
            <div class="repair-item" v-for="(item, index) in repairs" :key="index">
              <div class="repair-images">
                <div class="image-container">
                  <img :src="item.before" alt="Before repair" class="repair-image">
                  <div class="image-label">Before</div>
                </div>
                <div class="image-container">
                  <img :src="item.after" alt="After repair" alt="After repair" class="repair-image">
                  <div class="image-label">After</div>
                </div>
              </div>
              <div class="repair-details">
                <h3>{{ item.title }}</h3>
                <p>{{ item.description }}</p>
              </div>
            </div>
          </div>
        </div>
      </section>

      <section id="contact" class="contact">
        <div class="container">
          <h2 class="section-title">Contact Us</h2>
          <div class="contact-grid">
            <div class="contact-info">
              <h3>Get in Touch</h3>
              <p><i class="fas fa-phone"></i> (555) 123-4567</p>
              <p><i class="fas fa-envelope"></i> contact@fixitpro.example</p>
              <p><i class="fas fa-map-marker-alt"></i> Serving the Greater Metro Area</p>
              <div class="social-links">
                <a href="#"><i class="fab fa-facebook"></i></a>
                <a href="#"><i class="fab fa-instagram"></i></a>
                <a href="#"><i class="fab fa-yelp"></i></a>
              </div>
            </div>
            <form class="contact-form" @submit.prevent="submitForm">
              <div class="form-group">
                <input type="text" v-model="form.name" placeholder="Your Name" required>
              </div>
              <div class="form-group">
                <input type="email" v-model="form.email" placeholder="Your Email" required>
              </div>
              <div class="form-group">
                <input type="tel" v-model="form.phone" placeholder="Your Phone">
              </div>
              <div class="form-group">
                <textarea v-model="form.message" placeholder="Describe your project" required></textarea>
              </div>
              <button type="submit" class="btn">Send Message</button>
            </form>
          </div>
        </div>
      </section>
    </main>

    <footer class="footer">
      <div class="container">
        <p>&copy; {{ new Date().getFullYear() }} FixItPro. All rights reserved.</p>
      </div>
    </footer>
  </div>
</template>

<script>
export default {
  data() {
    return {
      services: [
        {
          title: 'Plumbing Repairs',
          description: 'Leaky faucets, clogged drains, toilet repairs and more',
          icon: 'fas fa-faucet'
        },
        {
          title: 'Electrical Work',
          description: 'Light fixtures, outlets, switches and minor electrical repairs',
          icon: 'fas fa-bolt'
        },
        {
          title: 'Carpentry',
          description: 'Custom shelving, trim work, door adjustments and repairs',
          icon: 'fas fa-hammer'
        },
        {
          title: 'Painting',
          description: 'Interior and exterior painting with quality finishes',
          icon: 'fas fa-paint-roller'
        },
        {
          title: 'Drywall Repair',
          description: 'Patch holes, cracks and water damage for seamless walls',
          icon: 'fas fa-home'
        },
        {
          title: 'General Maintenance',
          description: 'All the small jobs that keep your home in great shape',
          icon: 'fas fa-tools'
        }
      ],
      form: {
        name: '',
        email: '',
        phone: '',
        message: ''
      }
      repairs: [
        {
          title: 'Kitchen Cabinet Repair',
          description: 'Fixed broken hinges and repainted for a fresh new look',
          before: '/repair/kitchen-before.jpg',
          after: '/repair/kitchen-after.jpg'
        },
        {
          title: 'Bathroom Tile Replacement',
          description: 'Replaced cracked tiles and regrouted for a waterproof finish',
          before: '/repair/bathroom-before.jpg',
          after: '/repair/bathroom-after.jpg'
        },
        {
          title: 'Drywall Patch & Paint',
          description: 'Repaired large hole and matched existing paint perfectly',
          before: '/repair/wall-before.jpg',
          after: '/repair/wall-after.jpg'
        },
        {
          title: 'Deck Restoration',
          description: 'Sanded, stained and sealed weathered deck boards',
          before: '/repair/deck-before.jpg',
          after: '/repair/deck-after.jpg'
        }
      ]
    }
  },
  methods: {
    submitForm() {
      // In a real app, you would send this data to a server
      alert(`Thank you, ${this.form.name}! We'll contact you soon about your project.`);
      this.form = {
        name: '',
        email: '',
        phone: '',
        message: ''
      };
    }
  }
}
</script>

<style>
/* Font imports - add this to your index.html or use npm package */
@import url('https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap');
@import url('https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css');

/* Base Styles */
:root {
  --primary-color: #2c7be5;
  --secondary-color: #3e4e5a;
  --accent-color: #ff7b25;
  --light-color: #f8f9fa;
  --dark-color: #212529;
  --text-color: #495057;
  --white: #ffffff;
  --shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
  --transition: all 0.3s ease;
}

* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
}

body {
  font-family: 'Poppins', sans-serif;
  color: var(--text-color);
  line-height: 1.6;
  background-color: var(--white);
}

.container {
  width: 90%;
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 15px;
}

.btn {
  display: inline-block;
  background-color: var(--accent-color);
  color: var(--white);
  padding: 12px 25px;
  border: none;
  border-radius: 5px;
  text-decoration: none;
  font-weight: 500;
  transition: var(--transition);
  cursor: pointer;
}

.btn:hover {
  background-color: #e56c1a;
  transform: translateY(-3px);
  box-shadow: var(--shadow);
}

.section-title {
  font-size: 2.2rem;
  margin-bottom: 2rem;
  color: var(--secondary-color);
  text-align: center;
  position: relative;
}

.section-title::after {
  content: '';
  display: block;
  width: 80px;
  height: 4px;
  background-color: var(--accent-color);
  margin: 15px auto 0;
}

/* Header Styles */
.header {
  background-color: var(--white);
  box-shadow: var(--shadow);
  position: fixed;
  width: 100%;
  z-index: 1000;
  padding: 15px 0;
}

.header .container {
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.logo {
  font-size: 1.8rem;
  font-weight: 700;
  color: var(--secondary-color);
}

.logo span {
  color: var(--primary-color);
}

.nav a {
  color: var(--secondary-color);
  text-decoration: none;
  margin-left: 25px;
  font-weight: 500;
  transition: var(--transition);
}

.nav a:hover {
  color: var(--primary-color);
}

/* Hero Section */
.hero {
  background: linear-gradient(rgba(0, 0, 0, 0.6), rgba(0, 0, 0, 0.6)), url('https://images.unsplash.com/photo-1600585154340-be6161a56a0c?ixlib=rb-1.2.1&auto=format&fit=crop&w=1350&q=80') no-repeat center center/cover;
  height: 100vh;
  display: flex;
  align-items: center;
  text-align: center;
  color: var(--white);
  padding-top: 80px;
}

.hero-content h2 {
  font-size: 3rem;
  margin-bottom: 20px;
  animation: fadeInDown 1s ease;
}

.hero-content p {
  font-size: 1.2rem;
  margin-bottom: 30px;
  animation: fadeInUp 1s ease;
}

/* Services Section */
.services {
  padding: 80px 0;
  background-color: var(--light-color);
}

.services-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
  gap: 30px;
  margin-top: 40px;
}

.service-card {
  background-color: var(--white);
  padding: 30px;
  border-radius: 10px;
  text-align: center;
  box-shadow: var(--shadow);
  transition: var(--transition);
}

.service-card:hover {
  transform: translateY(-10px);
}

.service-icon {
  font-size: 3rem;
  color: var(--primary-color);
  margin-bottom: 20px;
}

.service-card h3 {
  font-size: 1.5rem;
  margin-bottom: 15px;
  color: var(--secondary-color);
}

/* About Section */
.about {
  padding: 80px 0;
}

.about-content {
  max-width: 800px;
  margin: 0 auto;
  text-align: center;
}

.features {
  display: flex;
  justify-content: center;
  flex-wrap: wrap;
  gap: 20px;
  margin-top: 30px;
}

.feature {
  display: flex;
  align-items: center;
  background-color: var(--light-color);
  padding: 10px 20px;
  border-radius: 30px;
}

.feature i {
  color: var(--accent-color);
  margin-right: 10px;
  font-size: 1.2rem;
}

/* Contact Section */
.contact {
  padding: 80px 0;
  background-color: var(--light-color);
}

.contact-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
  gap: 50px;
  margin-top: 40px;
}

.contact-info {
  background-color: var(--white);
  padding: 30px;
  border-radius: 10px;
  box-shadow: var(--shadow);
}

.contact-info h3 {
  font-size: 1.5rem;
  margin-bottom: 20px;
  color: var(--secondary-color);
}

.contact-info p {
  margin-bottom: 15px;
  display: flex;
  align-items: center;
}

.contact-info i {
  margin-right: 10px;
  color: var(--primary-color);
  width: 20px;
}

.social-links {
  display: flex;
  gap: 15px;
  margin-top: 25px;
}

.social-links a {
  color: var(--secondary-color);
  font-size: 1.5rem;
  transition: var(--transition);
}

.social-links a:hover {
  color: var(--primary-color);
}

.contact-form {
  background-color: var(--white);
  padding: 30px;
  border-radius: 10px;
  box-shadow: var(--shadow);
}

.form-group {
  margin-bottom: 20px;
}

.form-group input,
.form-group textarea {
  width: 100%;
  padding: 12px 15px;
  border: 1px solid #ddd;
  border-radius: 5px;
  font-family: inherit;
  transition: var(--transition);
}

.form-group input:focus,
.form-group textarea:focus {
  outline: none;
  border-color: var(--primary-color);
}

.form-group textarea {
  height: 150px;
  resize: vertical;
}

/* Footer */
.footer {
  background-color: var(--secondary-color);
  color: var(--white);
  text-align: center;
  padding: 20px 0;
}

/* Animations */
@keyframes fadeInDown {
  from {
    opacity: 0;
    transform: translateY(-30px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

@keyframes fadeInUp {
  from {
    opacity: 0;
    transform: translateY(30px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

/* Responsive Styles */
@media (max-width: 768px) {
  .header .container {
    flex-direction: column;
  }

  .logo {
    margin-bottom: 15px;
  }

  .nav a {
    margin: 0 10px;
  }

  .hero-content h2 {
    font-size: 2.2rem;
  }

  .section-title {
    font-size: 1.8rem;
  }
}

@media (max-width: 480px) {
  .hero-content h2 {
    font-size: 1.8rem;
  }

  .btn {
    padding: 10px 20px;
  }
}

/* Gallery Section */
.gallery {
  padding: 80px 0;
  background-color: var(--white);
}

.section-subtitle {
  text-align: center;
  margin-bottom: 40px;
  color: var(--text-color);
  font-size: 1.1rem;
}

.gallery-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(350px, 1fr));
  gap: 40px;
}

.repair-item {
  background-color: var(--light-color);
  border-radius: 10px;
  overflow: hidden;
  box-shadow: var(--shadow);
  transition: var(--transition);
}

.repair-item:hover {
  transform: translateY(-5px);
  box-shadow: 0 10px 20px rgba(0, 0, 0, 0.15);
}

.repair-images {
  display: flex;
}

.image-container {
  position: relative;
  flex: 1;
}

.repair-image {
  width: 100%;
  height: 250px;
  object-fit: cover;
  display: block;
}

.image-label {
  position: absolute;
  bottom: 10px;
  left: 10px;
  background-color: rgba(0, 0, 0, 0.7);
  color: white;
  padding: 5px 10px;
  border-radius: 4px;
  font-size: 0.9rem;
}

.repair-details {
  padding: 20px;
}

.repair-details h3 {
  color: var(--secondary-color);
  margin-bottom: 10px;
}

.repair-details p {
  color: var(--text-color);
  font-size: 0.95rem;
}

/* Responsive adjustments */
@media (max-width: 768px) {
  .repair-images {
    flex-direction: column;
  }
  
  .repair-image {
    height: 200px;
  }
  
  .gallery-grid {
    grid-template-columns: 1fr;
  }
}

</style>