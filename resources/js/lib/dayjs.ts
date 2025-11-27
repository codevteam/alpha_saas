import dayjs from "dayjs";
import jalaliday from "jalaliday";

dayjs.extend(jalaliday);
dayjs.locale("fa");
dayjs.calendar("jalali");

export default dayjs;
