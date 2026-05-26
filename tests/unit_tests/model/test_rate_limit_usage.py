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

from nautilus_trader.model.rate_limit_usage import RateLimitUsage


class TestRateLimitUsage:
    def test_instantiation(self):
        # Arrange
        ts_event = 1_000_000_000
        ts_init = 1_000_000_001

        # Act
        usage = RateLimitUsage(
            venue="binance",
            limit_type="REQUEST_WEIGHT",
            interval="MINUTE",
            used=50,
            limit=1200,
            remaining=1150,
            ts_event=ts_event,
            ts_init=ts_init,
        )

        # Assert
        assert usage.venue == "binance"
        assert usage.limit_type == "REQUEST_WEIGHT"
        assert usage.interval == "MINUTE"
        assert usage.used == 50
        assert usage.limit == 1200
        assert usage.remaining == 1150
        assert usage.ts_event == ts_event
        assert usage.ts_init == ts_init

    def test_equality(self):
        # Arrange
        ts_event = 1_000_000_000
        ts_init = 1_000_000_001

        usage1 = RateLimitUsage(
            venue="binance",
            limit_type="ORDERS",
            interval="MINUTE",
            used=5,
            limit=100,
            remaining=95,
            ts_event=ts_event,
            ts_init=ts_init,
        )
        usage2 = RateLimitUsage(
            venue="binance",
            limit_type="ORDERS",
            interval="MINUTE",
            used=5,
            limit=100,
            remaining=95,
            ts_event=ts_event,
            ts_init=ts_init,
        )

        # Assert
        assert usage1 == usage2
        assert hash(usage1) == hash(usage2)

    def test_inequality_different_used(self):
        # Arrange
        usage1 = RateLimitUsage(
            venue="binance",
            limit_type="ORDERS",
            interval="MINUTE",
            used=5,
            limit=100,
            remaining=95,
            ts_event=1,
            ts_init=1,
        )
        usage2 = RateLimitUsage(
            venue="binance",
            limit_type="ORDERS",
            interval="MINUTE",
            used=10,
            limit=100,
            remaining=90,
            ts_event=1,
            ts_init=1,
        )

        # Assert
        assert usage1 != usage2

    def test_to_dict_roundtrip(self):
        # Arrange
        usage = RateLimitUsage(
            venue="binance",
            limit_type="REQUEST_WEIGHT",
            interval="MINUTE",
            used=50,
            limit=1200,
            remaining=1150,
            ts_event=1_000_000_000,
            ts_init=1_000_000_001,
        )

        # Act
        d = RateLimitUsage.to_dict(usage)
        result = RateLimitUsage.from_dict(d)

        # Assert
        assert result == usage

    def test_repr(self):
        # Arrange
        usage = RateLimitUsage(
            venue="binance",
            limit_type="ORDERS",
            interval="MINUTE",
            used=5,
            limit=100,
            remaining=95,
            ts_event=1_000_000_000,
            ts_init=1_000_000_001,
        )

        # Act
        repr_str = repr(usage)

        # Assert
        assert "RateLimitUsage" in repr_str
        assert "binance" in repr_str
        assert "ORDERS" in repr_str
