import { LightningElement, wire, track } from 'lwc';
import getAccounts from '@salesforce/apex/AccountService.getAccounts';
import getContacts from '@salesforce/apex/AccountService.getContacts';

export default class AccountExplorer extends LightningElement {

    @track searchKey = '';
    @track accounts;
    @track contacts;

    columns = [
        { label: 'Name', fieldName: 'Name', type: 'text' },
        { label: 'Phone', fieldName: 'Phone', type: 'phone' },
        { label: 'Industry', fieldName: 'Industry', type: 'text' },
        { type: 'button', typeAttributes: { label: 'View Contacts', name: 'view' } }
    ];

    contactColumns = [
        { label: 'Name', fieldName: 'Name', type: 'text' },
        { label: 'Email', fieldName: 'Email', type: 'email' },
        { label: 'Phone', fieldName: 'Phone', type: 'phone' }
    ];

    // --- WIRE METHOD TO LOAD ACCOUNTS ---
    @wire(getAccounts, { searchKey: '$searchKey' })
    wiredAccounts({ data, error }) {
        if (data) {
            this.accounts = data;
        } else if (error) {
            console.error(error);
        }
    }

    handleSearch(event) {
        this.searchKey = event.target.value;
    }

    // --- IMPERATIVE METHOD TO LOAD CONTACTS ---
    handleRowClick(event) {
        const action = event.detail.action.name;
        const row = event.detail.row;

        if (action === 'view') {
            getContacts({ accountId: row.Id })
                .then(result => {
                    this.contacts = result;
                })
                .catch(error => {
                    console.error(error);
                });
        }
    }
}
