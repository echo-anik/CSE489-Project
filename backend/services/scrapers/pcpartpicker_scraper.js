const axios = require('axios');
const cheerio = require('cheerio');

class PCPartPickerScraper {
  constructor() {
    this.baseUrl = 'https://pcpartpicker.com';
    this.delay = 5000; // 5 seconds delay between requests
    this.maxRetries = 3;
  }

  // Add delay between requests to be respectful
  async sleep(ms) {
    return new Promise(resolve => setTimeout(resolve, ms));
  }

  // Generic fetch with retry logic
  async fetchWithRetry(url, retries = 0) {
    try {
      console.log(`Fetching: ${url}`);
      
      const response = await axios.get(url, {
        headers: {
          'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36',
          'Accept': 'text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8',
          'Accept-Language': 'en-US,en;q=0.5',
        },
        timeout: 30000,
      });

      return response.data;
    } catch (error) {
      console.error(`Fetch error (attempt ${retries + 1}):`, error.message);
      
      if (retries < this.maxRetries) {
        await this.sleep(this.delay * (retries + 1));
        return this.fetchWithRetry(url, retries + 1);
      }
      
      throw error;
    }
  }

  // Scrape CPU components
  async scrapeCPUs(limit = 50) {
    try {
      const url = `${this.baseUrl}/products/cpu/`;
      const html = await this.fetchWithRetry(url);
      const $ = cheerio.load(html);
      
      const cpus = [];
      
      $('.tr__product').slice(0, limit).each((index, element) => {
        try {
          const name = $(element).find('.td__name a').text().trim();
          const brand = name.split(' ')[0]; // AMD or Intel
          
          const specsText = $(element).find('.td__spec').text();
          const priceText = $(element).find('.td__price').text().trim();
          const price = this.parsePrice(priceText);
          
          // Parse specifications from text
          const specs = this.parseCPUSpecs(name, specsText);
          
          if (name && specs) {
            cpus.push({
              id: this.generateId(name),
              category: 'cpu',
              name,
              brand,
              model: name.replace(brand, '').trim(),
              specifications: specs,
              base_price: price,
              socket_type: specs.socket,
              tdp: specs.tdp,
              performance_tier: this.determinePerformanceTier(specs, 'cpu'),
              created_at: new Date().toISOString(),
              updated_at: new Date().toISOString(),
            });
          }
        } catch (error) {
          console.error('Error parsing CPU:', error.message);
        }
      });
      
      await this.sleep(this.delay);
      
      return cpus;
    } catch (error) {
      console.error('Error scraping CPUs:', error);
      throw error;
    }
  }

  // Scrape GPU components
  async scrapeGPUs(limit = 50) {
    try {
      const url = `${this.baseUrl}/products/video-card/`;
      const html = await this.fetchWithRetry(url);
      const $ = cheerio.load(html);
      
      const gpus = [];
      
      $('.tr__product').slice(0, limit).each((index, element) => {
        try {
          const name = $(element).find('.td__name a').text().trim();
          const brand = this.extractGPUBrand(name);
          
          const specsText = $(element).find('.td__spec').text();
          const priceText = $(element).find('.td__price').text().trim();
          const price = this.parsePrice(priceText);
          
          const specs = this.parseGPUSpecs(name, specsText);
          
          if (name && specs) {
            gpus.push({
              id: this.generateId(name),
              category: 'gpu',
              name,
              brand,
              model: name,
              specifications: specs,
              base_price: price,
              tdp: specs.tdp,
              length_mm: specs.length_mm,
              performance_tier: this.determinePerformanceTier(specs, 'gpu'),
              created_at: new Date().toISOString(),
              updated_at: new Date().toISOString(),
            });
          }
        } catch (error) {
          console.error('Error parsing GPU:', error.message);
        }
      });
      
      await this.sleep(this.delay);
      
      return gpus;
    } catch (error) {
      console.error('Error scraping GPUs:', error);
      throw error;
    }
  }

  // Scrape Motherboard components
  async scrapeMotherboards(limit = 50) {
    try {
      const url = `${this.baseUrl}/products/motherboard/`;
      const html = await this.fetchWithRetry(url);
      const $ = cheerio.load(html);
      
      const motherboards = [];
      
      $('.tr__product').slice(0, limit).each((index, element) => {
        try {
          const name = $(element).find('.td__name a').text().trim();
          const brand = name.split(' ')[0];
          
          const specsText = $(element).find('.td__spec').text();
          const priceText = $(element).find('.td__price').text().trim();
          const price = this.parsePrice(priceText);
          
          const specs = this.parseMotherboardSpecs(name, specsText);
          
          if (name && specs) {
            motherboards.push({
              id: this.generateId(name),
              category: 'motherboard',
              name,
              brand,
              model: name.replace(brand, '').trim(),
              specifications: specs,
              base_price: price,
              socket_type: specs.socket,
              ram_type: specs.ram_type,
              form_factor: specs.form_factor,
              created_at: new Date().toISOString(),
              updated_at: new Date().toISOString(),
            });
          }
        } catch (error) {
          console.error('Error parsing motherboard:', error.message);
        }
      });
      
      await this.sleep(this.delay);
      
      return motherboards;
    } catch (error) {
      console.error('Error scraping motherboards:', error);
      throw error;
    }
  }

  // Scrape RAM components
  async scrapeRAM(limit = 50) {
    try {
      const url = `${this.baseUrl}/products/memory/`;
      const html = await this.fetchWithRetry(url);
      const $ = cheerio.load(html);
      
      const ramModules = [];
      
      $('.tr__product').slice(0, limit).each((index, element) => {
        try {
          const name = $(element).find('.td__name a').text().trim();
          const brand = name.split(' ')[0];
          
          const specsText = $(element).find('.td__spec').text();
          const priceText = $(element).find('.td__price').text().trim();
          const price = this.parsePrice(priceText);
          
          const specs = this.parseRAMSpecs(name, specsText);
          
          if (name && specs) {
            ramModules.push({
              id: this.generateId(name),
              category: 'ram',
              name,
              brand,
              model: name.replace(brand, '').trim(),
              specifications: specs,
              base_price: price,
              ram_type: specs.type,
              created_at: new Date().toISOString(),
              updated_at: new Date().toISOString(),
            });
          }
        } catch (error) {
          console.error('Error parsing RAM:', error.message);
        }
      });
      
      await this.sleep(this.delay);
      
      return ramModules;
    } catch (error) {
      console.error('Error scraping RAM:', error);
      throw error;
    }
  }

  // Helper: Parse price from text
  parsePrice(priceText) {
    if (!priceText) return null;
    const match = priceText.match(/\$?(\d+(?:,\d{3})*(?:\.\d{2})?)/);
    return match ? parseFloat(match[1].replace(',', '')) : null;
  }

  // Helper: Generate unique ID
  generateId(name) {
    return name
      .toLowerCase()
      .replace(/[^a-z0-9]+/g, '-')
      .replace(/^-+|-+$/g, '')
      .substring(0, 50) + '-' + Date.now().toString(36);
  }

  // Helper: Extract GPU brand
  extractGPUBrand(name) {
    const brands = ['ASUS', 'MSI', 'Gigabyte', 'EVGA', 'Zotac', 'PNY', 'Sapphire', 'XFX', 'PowerColor'];
    for (const brand of brands) {
      if (name.toUpperCase().includes(brand.toUpperCase())) {
        return brand;
      }
    }
    return name.split(' ')[0];
  }

  // Helper: Parse CPU specifications
  parseCPUSpecs(name, specsText) {
    try {
      // Extract cores and threads
      const coreMatch = specsText.match(/(\d+)-Core/i) || name.match(/(\d+)-Core/i);
      const cores = coreMatch ? parseInt(coreMatch[1]) : 4;
      
      // Extract clock speed
      const clockMatch = specsText.match(/(\d+\.?\d*)\s*GHz/i);
      const baseClock = clockMatch ? parseFloat(clockMatch[1]) : 3.0;
      
      // Extract socket
      const socketMatch = specsText.match(/(LGA\d+|AM\d+|sTRX\d+)/i);
      const socket = socketMatch ? socketMatch[1] : 'Unknown';
      
      // Extract TDP
      const tdpMatch = specsText.match(/(\d+)\s*W\s+TDP/i);
      const tdp = tdpMatch ? parseInt(tdpMatch[1]) : 65;
      
      return {
        cores,
        threads: cores * 2, // Estimate if not specified
        base_clock: baseClock,
        boost_clock: baseClock + 0.5,
        socket,
        tdp,
      };
    } catch (error) {
      console.error('Error parsing CPU specs:', error);
      return null;
    }
  }

  // Helper: Parse GPU specifications
  parseGPUSpecs(name, specsText) {
    try {
      // Extract chipset
      const chipset = name.match(/(RTX|GTX|RX|Arc)\s*\d+/i)?.[0] || 'Unknown';
      
      // Extract VRAM
      const vramMatch = specsText.match(/(\d+)\s*GB/i) || name.match(/(\d+)\s*GB/i);
      const vramGb = vramMatch ? parseInt(vramMatch[1]) : 8;
      
      // Extract length
      const lengthMatch = specsText.match(/(\d+)\s*mm/i);
      const lengthMm = lengthMatch ? parseInt(lengthMatch[1]) : 280;
      
      // Estimate TDP based on chipset
      let tdp = 200;
      if (chipset.includes('4090')) tdp = 450;
      else if (chipset.includes('4080')) tdp = 320;
      else if (chipset.includes('4070')) tdp = 200;
      else if (chipset.includes('7900')) tdp = 300;
      
      return {
        chipset,
        vram_gb: vramGb,
        vram_type: 'GDDR6',
        base_clock: 1500,
        boost_clock: 2500,
        length_mm: lengthMm,
        tdp,
        pcie_slots: 2.5,
      };
    } catch (error) {
      console.error('Error parsing GPU specs:', error);
      return null;
    }
  }

  // Helper: Parse Motherboard specifications
  parseMotherboardSpecs(name, specsText) {
    try {
      // Extract socket
      const socketMatch = specsText.match(/(LGA\d+|AM\d+|sTRX\d+)/i) || name.match(/(LGA\d+|AM\d+|sTRX\d+)/i);
      const socket = socketMatch ? socketMatch[1] : 'Unknown';
      
      // Extract form factor
      const formFactorMatch = specsText.match(/(ATX|Micro ATX|Mini ITX|E-ATX)/i);
      const formFactor = formFactorMatch ? formFactorMatch[1] : 'ATX';
      
      // Extract RAM type
      const ramTypeMatch = specsText.match(/DDR(\d)/i);
      const ramType = ramTypeMatch ? `DDR${ramTypeMatch[1]}` : 'DDR4';
      
      // Extract chipset
      const chipset = name.match(/(B\d+|X\d+|Z\d+|H\d+)/i)?.[0] || 'Unknown';
      
      return {
        socket,
        chipset,
        form_factor: formFactor,
        ram_type: ramType,
        ram_slots: 4,
        max_ram_gb: 128,
        max_ram_speed: 5600,
      };
    } catch (error) {
      console.error('Error parsing motherboard specs:', error);
      return null;
    }
  }

  // Helper: Parse RAM specifications
  parseRAMSpecs(name, specsText) {
    try {
      // Extract type
      const typeMatch = name.match(/DDR(\d)/i);
      const type = typeMatch ? `DDR${typeMatch[1]}` : 'DDR4';
      
      // Extract speed
      const speedMatch = name.match(/(\d{4,5})/);
      const speedMhz = speedMatch ? parseInt(speedMatch[1]) : 3200;
      
      // Extract capacity
      const capacityMatch = name.match(/(\d+)\s*GB/i);
      const capacityGb = capacityMatch ? parseInt(capacityMatch[1]) : 16;
      
      // Extract modules
      const modulesMatch = name.match(/(\d+)\s*x/i);
      const modules = modulesMatch ? parseInt(modulesMatch[1]) : 2;
      
      return {
        type,
        speed_mhz: speedMhz,
        capacity_gb: capacityGb,
        modules,
      };
    } catch (error) {
      console.error('Error parsing RAM specs:', error);
      return null;
    }
  }

  // Helper: Determine performance tier
  determinePerformanceTier(specs, category) {
    if (category === 'cpu') {
      if (specs.cores >= 16) return 'High-End';
      if (specs.cores >= 8) return 'Mid-Range';
      if (specs.cores >= 4) return 'Budget';
      return 'Entry-Level';
    } else if (category === 'gpu') {
      if (specs.vram_gb >= 16) return 'High-End';
      if (specs.vram_gb >= 12) return 'Mid-Range';
      if (specs.vram_gb >= 8) return 'Budget';
      return 'Entry-Level';
    }
    return 'Mid-Range';
  }

  // Main scrape function
  async scrapeAll(categories = ['cpu', 'gpu', 'motherboard', 'ram']) {
    const results = {};
    
    try {
      if (categories.includes('cpu')) {
        console.log('Scraping CPUs...');
        results.cpus = await this.scrapeCPUs();
        console.log(`Scraped ${results.cpus.length} CPUs`);
      }
      
      if (categories.includes('gpu')) {
        console.log('Scraping GPUs...');
        results.gpus = await this.scrapeGPUs();
        console.log(`Scraped ${results.gpus.length} GPUs`);
      }
      
      if (categories.includes('motherboard')) {
        console.log('Scraping Motherboards...');
        results.motherboards = await this.scrapeMotherboards();
        console.log(`Scraped ${results.motherboards.length} motherboards`);
      }
      
      if (categories.includes('ram')) {
        console.log('Scraping RAM...');
        results.ram = await this.scrapeRAM();
        console.log(`Scraped ${results.ram.length} RAM modules`);
      }
      
      return results;
    } catch (error) {
      console.error('Error in scrapeAll:', error);
      throw error;
    }
  }
}

module.exports = PCPartPickerScraper;
