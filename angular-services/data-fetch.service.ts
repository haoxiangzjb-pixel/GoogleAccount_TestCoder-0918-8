import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders } from '@angular/common/http';
import { Observable } from 'rxjs';

@Injectable({
  providedIn: 'root'
})
export class DataFetchService {
  
  private baseUrl = 'https://jsonplaceholder.typicode.com'; // Пример API
  
  constructor(private http: HttpClient) { }
  
  /**
   * Метод для получения данных через HTTP GET запрос
   * @param endpoint - конечная точка API
   * @returns Observable с данными
   */
  getData<T>(endpoint: string): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.get<T>(url);
  }
  
  /**
   * Метод для отправки данных через HTTP POST запрос
   * @param endpoint - конечная точка API
   * @param data - данные для отправки
   * @returns Observable с результатом
   */
  postData<T>(endpoint: string, data: any): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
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
  putData<T>(endpoint: string, data: any): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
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
  deleteData<T>(endpoint: string): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.delete<T>(url);
  }
}