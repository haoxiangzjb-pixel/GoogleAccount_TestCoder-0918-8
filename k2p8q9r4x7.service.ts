import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders, HttpParams } from '@angular/common/http';
import { Observable, throwError } from 'rxjs';
import { catchError, retry } from 'rxjs/operators';

export interface ApiResponse<T = any> {
  data?: T;
  message?: string;
  status?: number;
}

@Injectable({
  providedIn: 'root'
})
export class RandomDataService {
  private apiUrl = 'https://jsonplaceholder.typicode.com'; // Example API

  constructor(private http: HttpClient) { }

  /**
   * Fetch data from the specified endpoint
   */
  fetchData<T>(endpoint: string): Observable<ApiResponse<T>> {
    const url = `${this.apiUrl}/${endpoint}`;
    
    return this.http.get<T>(url).pipe(
      retry(2), // Retry failed request up to 2 times
      catchError(this.handleError),
      // Transform response to our ApiResponse interface
      // In a real application, you might want to map the response differently
    ) as Observable<ApiResponse<T>>;
  }

  /**
   * Post data to the specified endpoint
   */
  postData<T>(endpoint: string, data: any): Observable<ApiResponse<T>> {
    const url = `${this.apiUrl}/${endpoint}`;
    const headers = new HttpHeaders({
      'Content-Type': 'application/json'
    });

    return this.http.post<T>(url, data, { headers }).pipe(
      catchError(this.handleError)
    ) as Observable<ApiResponse<T>>;
  }

  /**
   * Update data at the specified endpoint
   */
  updateData<T>(endpoint: string, data: any): Observable<ApiResponse<T>> {
    const url = `${this.apiUrl}/${endpoint}`;
    const headers = new HttpHeaders({
      'Content-Type': 'application/json'
    });

    return this.http.put<T>(url, data, { headers }).pipe(
      catchError(this.handleError)
    ) as Observable<ApiResponse<T>>;
  }

  /**
   * Delete data at the specified endpoint
   */
  deleteData<T>(endpoint: string): Observable<ApiResponse<T>> {
    const url = `${this.apiUrl}/${endpoint}`;

    return this.http.delete<T>(url).pipe(
      catchError(this.handleError)
    ) as Observable<ApiResponse<T>>;
  }

  /**
   * Handle HTTP errors
   */
  private handleError(error: any) {
    console.error('An error occurred:', error);
    return throwError(() => error);
  }
}