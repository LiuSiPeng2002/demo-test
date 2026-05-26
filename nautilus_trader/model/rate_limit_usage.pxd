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

from nautilus_trader.core.data cimport Data


cdef class RateLimitUsage(Data):
    cdef readonly str venue
    """The venue name (e.g. 'binance').\n\n:returns: `str`"""
    cdef readonly str limit_type
    """The rate limit type.\n\n:returns: `str`"""
    cdef readonly str interval
    """The rate limit interval.\n\n:returns: `str`"""
    cdef readonly int used
    """The current usage.\n\n:returns: `int`"""
    cdef readonly int limit
    """The total limit.\n\n:returns: `int`"""
    cdef readonly int remaining
    """The remaining usage.\n\n:returns: `int`"""
    cdef readonly uint64_t ts_event
    """UNIX timestamp (nanoseconds) when the data event occurred.\n\n:returns: `uint64_t`"""
    cdef readonly uint64_t ts_init
    """UNIX timestamp (nanoseconds) when the instance was created.\n\n:returns: `uint64_t`"""

    @staticmethod
    cdef RateLimitUsage from_dict_c(dict values)

    @staticmethod
    cdef dict to_dict_c(RateLimitUsage obj)
