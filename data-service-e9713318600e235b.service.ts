import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders } from '@angular/common/http';
import { Observable } from 'rxjs';

export interface DataResponse {
  [key: string]: any;
}

@Injectable({
  providedIn: 'root'
})
export class DataService {
  private apiUrl = 'https://jsonplaceholder.typicode.com'; // Default API URL

  constructor(private http: HttpClient) { }

  // GET request
  getData(endpoint: string): Observable<DataResponse> {
    return this.http.get<DataResponse>(`${this.apiUrl}/${endpoint}`);
  }

  // GET request with parameters
  getDataWithParams(endpoint: string, params: any): Observable<DataResponse> {
    return this.http.get<DataResponse>(`${this.apiUrl}/${endpoint}`, { params });
  }

  // POST request
  postData(endpoint: string, data: any): Observable<DataResponse> {
    const headers = new HttpHeaders({
      'Content-Type': 'application/json'
    });
    return this.http.post<DataResponse>(`${this.apiUrl}/${endpoint}`, data, { headers });
  }

  // PUT request
  updateData(endpoint: string, data: any): Observable<DataResponse> {
    const headers = new HttpHeaders({
      'Content-Type': 'application/json'
    });
    return this.http.put<DataResponse>(`${this.apiUrl}/${endpoint}`, data, { headers });
  }

  // DELETE request
  deleteData(endpoint: string): Observable<DataResponse> {
    return this.http.delete<DataResponse>(`${this.apiUrl}/${endpoint}`);
  }

  // Custom request with full configuration
  customRequest(method: string, endpoint: string, data?: any, options?: any): Observable<DataResponse> {
    const url = `${this.apiUrl}/${endpoint}`;
    
    switch (method.toUpperCase()) {
      case 'GET':
        return this.http.get<DataResponse>(url, options);
      case 'POST':
        return this.http.post<DataResponse>(url, data, options);
      case 'PUT':
        return this.http.put<DataResponse>(url, data, options);
      case 'DELETE':
        return this.http.delete<DataResponse>(url, options);
      default:
        throw new Error(`Unsupported HTTP method: ${method}`);
    }
  }
}