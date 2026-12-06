.css-palette__section {
	display: flex;
	flex-wrap: wrap;
	align-items: stretch;
	gap: 0.75em;
}

.css-palette__card {
	box-sizing: border-box;
	width: 18em;
	height: 6em;
	margin: 0;
	table-layout: fixed;
}

.css-palette__card td {
	vertical-align: middle;
}

.css-palette__card td:first-child {
	width: 4em;
}

.css-palette__swatch,
.css-palette__swatch--empty {
	display: block;
	box-sizing: border-box;
	width: 3em;
	height: 3em;
	border: 1px solid #72777d;
	border-radius: 3px;
}

.css-palette__swatch--empty {
	background-color: #eee;
}
