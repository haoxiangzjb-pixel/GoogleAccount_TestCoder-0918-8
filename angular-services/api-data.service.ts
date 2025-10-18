import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders } from '@angular/common/http';
import { Observable } from 'rxjs';

@Injectable({
  providedIn: 'root'
})
export class ApiDataService {
  
  private apiUrl = 'https://api.example.com'; // Пример базового URL
  
  constructor(private http: HttpClient) { }
  
  /**
   * Метод для получения данных через HTTP GET запрос
   * @param endpoint - конечная точка API
   * @returns Observable с данными
   */
  fetchData<T>(endpoint: string): Observable<T> {
    const url = `${this.apiUrl}/${endpoint}`;
    return this.http.get<T>(url);
  }
  
  /**
   * Метод для отправки данных через HTTP POST запрос
   * @param endpoint - конечная точка API
   * @param data - данные для отправки
   * @returns Observable с результатом
   */
  sendData<T>(endpoint: string, data: any): Observable<T> {
    const url = `${this.apiUrl}/${endpoint}`;
    const headers = new HttpHeaders({
      'Content-Type': 'application/json'
    });
    
    return this.http.post<T>(url, data, { headers });
  }
  
  /**
   * Метод для обновления данных через HTTP PUT запрос
   * @param endpoint - конечная точка API
   * @param data - данные для обновления
   * @returns Observable с результатом
   */
  updateData<T>(endpoint: string, data: any): Observable<T> {
    const url = `${this.apiUrl}/${endpoint}`;
    const headers = new HttpHeaders({
      'Content-Type': 'application/json'
    });
    
    return this.http.put<T>(url, data, { headers });
  }
  
  /**
   * Метод для удаления данных через HTTP DELETE запрос
   * @param endpoint - конечная точка API
   * @returns Observable с результатом
   */
  removeData<T>(endpoint: string): Observable<T> {
    const url = `${this.apiUrl}/${endpoint}`;
    return this.http.delete<T>(url);
  }
}