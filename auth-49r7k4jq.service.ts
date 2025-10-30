import { Injectable } from '@angular/core';
import { BehaviorSubject, Observable } from 'rxjs';

export interface User {
  id: number;
  username: string;
  email: string;
  // otros campos según sea necesario
}

@Injectable({
  providedIn: 'root'
})
export class AuthService {
  private currentUserSubject = new BehaviorSubject<User | null>(null);
  public currentUser$ = this.currentUserSubject.asObservable();

  constructor() {
    // Verificar si hay un usuario en sessionStorage o localStorage al iniciar
    const storedUser = sessionStorage.getItem('currentUser');
    if (storedUser) {
      this.currentUserSubject.next(JSON.parse(storedUser));
    }
  }

  login(username: string, password: string): Observable<any> {
    // Simulación de llamada a API de autenticación
    return new Observable(observer => {
      // Aquí normalmente harías una llamada HTTP a tu backend
      setTimeout(() => {
        if (username === 'admin' && password === 'password') { // Credenciales de ejemplo
          const mockUser: User = {
            id: 1,
            username: username,
            email: `${username}@example.com`
          };
          this.currentUserSubject.next(mockUser);
          sessionStorage.setItem('currentUser', JSON.stringify(mockUser));
          observer.next({ success: true, user: mockUser });
        } else {
          observer.next({ success: false, message: 'Credenciales inválidas' });
        }
        observer.complete();
      }, 1000);
    });
  }

  logout(): void {
    // Eliminar usuario del sessionStorage
    sessionStorage.removeItem('currentUser');
    this.currentUserSubject.next(null);
  }

  isAuthenticated(): boolean {
    return this.currentUserSubject.value !== null;
  }

  getCurrentUser(): User | null {
    return this.currentUserSubject.value;
  }

  // Método para verificar si el token ha expirado (si usas tokens JWT)
  isTokenExpired(): boolean {
    // Implementación dependerá de cómo manejes los tokens
    // Por ejemplo, si guardas la fecha de expiración en sessionStorage
    const expiration = sessionStorage.getItem('token_expiration');
    if (!expiration) {
      return true;
    }
    return Date.now() > parseInt(expiration, 10);
  }

  // Método para renovar token si está a punto de expirar
  refreshToken(): Observable<any> {
    // Implementación dependerá de tu backend
    return new Observable(observer => {
      // Lógica para renovar token
      observer.next();
      observer.complete();
    });
  }
}