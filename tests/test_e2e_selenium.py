import os
import uuid
from datetime import date, timedelta
from urllib.parse import urlparse, parse_qs

import pytest
import httpx

pytestmark = pytest.mark.skipif(os.getenv('RUN_E2E') != '1', reason='E2E requires deployed stack')

@pytest.fixture
def driver():
    from selenium import webdriver
    options = webdriver.ChromeOptions()
    options.add_argument('--headless=new')
    options.add_argument('--window-size=1280,900')
    browser = webdriver.Chrome(options=options)
    yield browser
    browser.quit()

def test_catalog(driver):
    from selenium.webdriver.common.by import By
    driver.get('http://localhost/index.html')
    assert 'Event Manager' in driver.title
    assert driver.find_element(By.TAG_NAME, 'h1').text == 'Event Catalog'

def test_create_event_workflow(driver):
    from selenium.webdriver.common.by import By
    from selenium.webdriver.support.ui import WebDriverWait
    from selenium.webdriver.support import expected_conditions as EC
    title = 'DevOps Summit ' + uuid.uuid4().hex[:8]
    base = 'http://localhost'
    driver.get(base + '/create-event.html')
    driver.find_element(By.ID, 'title').send_keys(title)
    driver.find_element(By.ID, 'location').send_keys('Constantine')
    driver.find_element(By.ID, 'capacity').send_keys('150')
    future = (date.today() + timedelta(days=30)).isoformat()
    driver.execute_script('arguments[0].value = arguments[1]', driver.find_element(By.ID, 'date'), future)
    driver.find_element(By.ID, 'submit-btn').click()
    wait = WebDriverWait(driver, 20)
    wait.until(EC.url_contains('event-details.html?id='))
    wait.until(EC.text_to_be_present_in_element((By.ID, 'event-title'), title))
    event_id = parse_qs(urlparse(driver.current_url).query)['id'][0]
    driver.refresh()
    wait.until(EC.text_to_be_present_in_element((By.ID, 'event-title'), title))
    r = httpx.get(f'{base}/events/{event_id}', timeout=10)
    assert r.status_code == 200
    assert r.json()['title'] == title
    assert r.json()['capacity'] == 150