# Declares the custom logger for the capsim package, utilizing Colorama for colored output in the console.
# NOTE: do NOT import logger from FastApi, because this will break the colorama formatting. Instead, import this logger from here
# Instead use 'from report.custom_log import logger'

from colorama import Fore
import logging


class ColoramaLevelFormatter(logging.Formatter):
    # Directly link logging integer weights to Colorama Fore properties
    LEVEL_COLORS = {
        logging.DEBUG: Fore.CYAN,
        logging.INFO: Fore.GREEN,
        logging.WARNING: Fore.YELLOW,
        logging.ERROR: Fore.RED,
        logging.CRITICAL: Fore.MAGENTA,
    }

    def format(self, record):
        # Fallback to standard color reset if level is unmapped
        color = self.LEVEL_COLORS.get(record.levelno, Fore.RESET)

        # Structure the padded layout wrapped securely in Colorama bounds
        self._style._fmt = f"{color}%(levelname)-10s %(message)s{Fore.RESET}"
        return super().format(record)


# WAS...
# FORMAT = f"{Fore.YELLOW}%(levelname)-8s %(name)s - %(message)s{Fore.RESET}"
# logging.basicConfig(format=FORMAT, level=logging.DEBUG)

handler = logging.StreamHandler()
handler.setFormatter(ColoramaLevelFormatter())

logger = logging.getLogger("capsim")
logger.handlers = [handler]
logger.setLevel(logging.INFO)
logger.info("Started Logging")
