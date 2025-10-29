import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders } from '@angular/common/http';
import { Observable } from 'rxjs';

export interface DataResponse {
  // Define the structure of your expected response data here
  [key: string]: any;
}

@Injectable({
  providedIn: 'root'
})
export class DataFetchService {
  private baseUrl = 'https://api.example.com'; // Replace with your API base URL

  constructor(private http: HttpClient) { }

  /**
   * Generic GET request
   * @param endpoint API endpoint to fetch data from
   */
  getData(endpoint: string): Observable<DataResponse> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.get<DataResponse>(url);
  }

  /**
   * Generic POST request
   * @param endpoint API endpoint to send data to
   * @param data Data to send in the request body
   */
  postData(endpoint: string, data: any): Observable<DataResponse> {
    const url = `${this.baseUrl}/${endpoint}`;
    const headers = new HttpHeaders({
      'Content-Type': 'application/json'
    });
    return this.http.post<DataResponse>(url, data, { headers });
  }

  /**
   * Generic PUT request
   * @param endpoint API endpoint to update
   * @param data Data to send in the request body
   */
  putData(endpoint: string, data: any): Observable<DataResponse> {
    const url = `${this.baseUrl}/${endpoint}`;
    const headers = new HttpHeaders({
      'Content-Type': 'application/json'
    });
    return this.http.put<DataResponse>(url, data, { headers });
  }

  /**
   * Generic DELETE request
   * @param endpoint API endpoint to delete
   */
  deleteData(endpoint: string): Observable<DataResponse> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.delete<DataResponse>(url);
  }

  /**
   * Set a custom base URL if needed
   * @param url New base URL for API requests
   */
  setBaseUrl(url: string): void {
    this.baseUrl = url;
  }
}