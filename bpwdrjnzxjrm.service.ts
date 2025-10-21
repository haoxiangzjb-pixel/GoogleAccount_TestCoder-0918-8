import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders } from '@angular/common/http';
import { Observable } from 'rxjs';

export interface DataItem {
  id: number;
  name: string;
  // Add other properties as needed for your data model
}

@Injectable({
  providedIn: 'root'
})
export class BpwdrjnzxjrmService {
  private apiUrl = 'https://api.example.com/data'; // Replace with your actual API endpoint

  constructor(private http: HttpClient) { }

  // GET request
  getData(): Observable<DataItem[]> {
    return this.http.get<DataItem[]>(this.apiUrl);
  }

  // GET request by ID
  getDataById(id: number): Observable<DataItem> {
    return this.http.get<DataItem>(`${this.apiUrl}/${id}`);
  }

  // POST request
  postData(item: DataItem): Observable<DataItem> {
    const headers = new HttpHeaders({
      'Content-Type': 'application/json'
    });
    return this.http.post<DataItem>(this.apiUrl, item, { headers });
  }

  // PUT request
  updateData(id: number, item: DataItem): Observable<DataItem> {
    const headers = new HttpHeaders({
      'Content-Type': 'application/json'
    });
    return this.http.put<DataItem>(`${this.apiUrl}/${id}`, item, { headers });
  }

  // DELETE request
  deleteData(id: number): Observable<any> {
    return this.http.delete(`${this.apiUrl}/${id}`);
  }
}