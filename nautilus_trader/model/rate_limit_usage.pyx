# -------------------------------------------------------------------------------------------------
#  Copyright (C) 2015-2026 Nautech Systems Pty Ltd. All rights reserved.
#  https://nautechsystems.io
#
#  Licensed under the GNU Lesser General Public License Version 3.0 (the "License");
#  You may not use this file except in compliance with the License.
#  You may obtain a copy of the License at https://www.gnu.org/licenses/lgpl-3.0.en.html
#
#  Unless required by applicable law or agreed to in writing, software
#  distributed under the License is distributed on an "AS IS" BASIS,
#  WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
#  See the License for the specific language governing permissions and
#  limitations under the License.
# -------------------------------------------------------------------------------------------------

from libc.stdint cimport uint64_t

from nautilus_trader.core.correctness cimport Condition
from nautilus_trader.core.data cimport Data


cdef class RateLimitUsage(Data):
    """
    Represents a rate limit usage data event from a trading venue.

    Contains the current usage, total limit, and remaining capacity
    for a specific rate limit type and time window (e.g. IP-based
    request weight per minute or account-based order count per day).

    Parameters
    ----------
    venue : str
        The venue name (e.g. 'binance').
    limit_type : str
        The rate limit type (e.g. REQUEST_WEIGHT, ORDERS, RAW_REQUESTS).
    interval : str
        The rate limit interval (e.g. SECOND, MINUTE, DAY).
    used : int
        The current usage.
    limit : int
        The total limit.
    remaining : int
        The remaining usage.
    ts_event : uint64_t
        UNIX timestamp (nanoseconds) when the data event occurred.
    ts_init : uint64_t
        UNIX timestamp (nanoseconds) when the instance was created.

    """

    def __init__(
        self,
        str venue,
        str limit_type,
        str interval,
        int used,
        int limit,
        int remaining,
        uint64_t ts_event,
        uint64_t ts_init,
    ) -> None:
        self.venue = venue
        self.limit_type = limit_type
        self.interval = interval
        self.used = used
        self.limit = limit
        self.remaining = remaining
        self.ts_event = ts_event
        self.ts_init = ts_init

    def __eq__(self, RateLimitUsage other) -> bool:
        if other is None:
            return False
        return RateLimitUsage.to_dict_c(self) == RateLimitUsage.to_dict_c(other)

    def __hash__(self) -> int:
        return hash(frozenset(RateLimitUsage.to_dict_c(self)))

    def __repr__(self) -> str:
        return (
            f"{type(self).__name__}("
            f"venue={self.venue}, "
            f"limit_type={self.limit_type}, "
            f"interval={self.interval}, "
            f"used={self.used}, "
            f"limit={self.limit}, "
            f"remaining={self.remaining}, "
            f"ts_event={self.ts_event})"
        )

    @staticmethod
    cdef RateLimitUsage from_dict_c(dict values):
        Condition.not_none(values, "values")
        return RateLimitUsage(
            venue=values["venue"],
            limit_type=values["limit_type"],
            interval=values["interval"],
            used=values["used"],
            limit=values["limit"],
            remaining=values["remaining"],
            ts_event=values["ts_event"],
            ts_init=values["ts_init"],
        )

    @staticmethod
    cdef dict to_dict_c(RateLimitUsage obj):
        Condition.not_none(obj, "obj")
        return {
            "type": "RateLimitUsage",
            "venue": obj.venue,
            "limit_type": obj.limit_type,
            "interval": obj.interval,
            "used": obj.used,
            "limit": obj.limit,
            "remaining": obj.remaining,
            "ts_event": obj.ts_event,
            "ts_init": obj.ts_init,
        }

    @staticmethod
    def from_dict(dict values) -> RateLimitUsage:
        """
        Return a rate limit usage from the given dict values.

        Parameters
        ----------
        values : dict[str, object]
            The values for initialization.

        Returns
        -------
        RateLimitUsage

        """
        return RateLimitUsage.from_dict_c(values)

    @staticmethod
    def to_dict(RateLimitUsage obj) -> dict:
        """
        Return a dictionary representation of this object.

        Returns
        -------
        dict[str, object]

        """
        return RateLimitUsage.to_dict_c(obj)
