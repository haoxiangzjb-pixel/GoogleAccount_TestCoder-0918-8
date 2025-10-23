import { NgModule } from '@angular/core';
import { BrowserModule } from '@angular/platform-browser';

import { UserProfileComponent } from './components/user-profile/user-profile.component';
import { DateFormatPipe } from './pipes/date-format.pipe';

@NgModule({
  declarations: [
    UserProfileComponent,
    DateFormatPipe
  ],
  imports: [
    BrowserModule
  ],
  providers: [],
  bootstrap: [UserProfileComponent]
})
export class AppModule { }